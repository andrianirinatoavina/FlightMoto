-- =========================================================
-- FLIGHTMOTO - Schema MySQL 8.0+
-- Encodage : utf8mb4
-- Dates : DATETIME
-- Montants : DECIMAL(12,2)
-- =========================================================

CREATE DATABASE IF NOT EXISTS flightmoto
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE flightmoto;

CREATE TABLE IF NOT EXISTS depot (
    id_depot INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE,
    adresse VARCHAR(255) NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS zone_livraison (
    id_zone INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE,
    description TEXT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS moto (
    id_moto INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    immatriculation VARCHAR(30) NOT NULL UNIQUE,
    marque VARCHAR(80) NULL,
    modele VARCHAR(80) NULL,
    date_mise_en_service DATE NULL,
    active TINYINT(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS livreur (
    id_livreur INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    telephone VARCHAR(30) NULL UNIQUE,
    date_embauche DATE NULL,
    actif TINYINT(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB;

-- Une distance est définie pour chaque couple dépôt-zone.
CREATE TABLE IF NOT EXISTS distance_depot_zone (
    id_depot INT UNSIGNED NOT NULL,
    id_zone INT UNSIGNED NOT NULL,
    distance_km DECIMAL(8,2) NOT NULL,
    PRIMARY KEY (id_depot, id_zone),
    CONSTRAINT chk_distance_positive CHECK (distance_km > 0),
    CONSTRAINT fk_distance_depot
        FOREIGN KEY (id_depot) REFERENCES depot(id_depot),
    CONSTRAINT fk_distance_zone
        FOREIGN KEY (id_zone) REFERENCES zone_livraison(id_zone)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS tournee (
    id_tournee BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    date_debut DATETIME NOT NULL,
    date_fin DATETIME NOT NULL,
    recette DECIMAL(12,2) NOT NULL DEFAULT 0,
    carburant DECIMAL(12,2) NOT NULL DEFAULT 0,
    id_moto INT UNSIGNED NOT NULL,
    id_livreur INT UNSIGNED NOT NULL,
    id_depot INT UNSIGNED NOT NULL,
    id_zone INT UNSIGNED NOT NULL,

    CONSTRAINT chk_tournee_dates CHECK (date_fin > date_debut),
    CONSTRAINT chk_tournee_recette CHECK (recette >= 0),
    CONSTRAINT chk_tournee_carburant CHECK (carburant >= 0),

    CONSTRAINT fk_tournee_moto
        FOREIGN KEY (id_moto) REFERENCES moto(id_moto),
    CONSTRAINT fk_tournee_livreur
        FOREIGN KEY (id_livreur) REFERENCES livreur(id_livreur),
    CONSTRAINT fk_tournee_distance
        FOREIGN KEY (id_depot, id_zone)
        REFERENCES distance_depot_zone(id_depot, id_zone),

    INDEX idx_tournee_date_debut (date_debut),
    INDEX idx_tournee_moto (id_moto),
    INDEX idx_tournee_livreur (id_livreur)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS panne_moto (
    id_panne BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_moto INT UNSIGNED NOT NULL,
    date_debut DATETIME NOT NULL,
    date_fin DATETIME NULL,
    description TEXT NULL,

    CONSTRAINT chk_panne_dates
        CHECK (date_fin IS NULL OR date_fin >= date_debut),
    CONSTRAINT fk_panne_moto
        FOREIGN KEY (id_moto) REFERENCES moto(id_moto),

    INDEX idx_panne_moto_periode (id_moto, date_debut, date_fin)
) ENGINE=InnoDB;

-- Historique des paramètres par moto.
-- Pour modifier un paramètre, ajouter une nouvelle ligne datée.
CREATE TABLE IF NOT EXISTS parametre_salaire (
    id_parametre BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_moto INT UNSIGNED NOT NULL,
    date_application DATE NOT NULL,
    versement_minimum DECIMAL(12,2) NOT NULL,
    taux_superieur DECIMAL(5,2) NOT NULL DEFAULT 25.00,
    taux_inferieur DECIMAL(5,2) NOT NULL DEFAULT 8.00,

    CONSTRAINT uq_parametre_moto_date UNIQUE (id_moto, date_application),
    CONSTRAINT chk_versement_minimum CHECK (versement_minimum >= 0),
    CONSTRAINT chk_taux_superieur CHECK (taux_superieur BETWEEN 0 AND 100),
    CONSTRAINT chk_taux_inferieur CHECK (taux_inferieur BETWEEN 0 AND 100),
    CONSTRAINT fk_parametre_moto
        FOREIGN KEY (id_moto) REFERENCES moto(id_moto),

    INDEX idx_parametre_moto_date (id_moto, date_application)
) ENGINE=InnoDB;

-- =========================================================
-- Déclencheurs de règles de gestion
-- MySQL 8.0+
-- =========================================================

DELIMITER $$

-- Un livreur garde la même moto pendant une journée.
CREATE TRIGGER trg_tournee_regles_insert
BEFORE INSERT ON tournee
FOR EACH ROW
BEGIN
    IF EXISTS (
        SELECT 1
        FROM tournee t
        WHERE t.id_livreur = NEW.id_livreur
          AND DATE(t.date_debut) = DATE(NEW.date_debut)
          AND t.id_moto <> NEW.id_moto
    ) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Un livreur ne peut pas changer de moto pendant une meme journee';
    END IF;

    IF EXISTS (
        SELECT 1
        FROM tournee t
        WHERE t.id_livreur = NEW.id_livreur
          AND NEW.date_debut < t.date_fin
          AND NEW.date_fin > t.date_debut
    ) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Le livreur a deja une tournee pendant cette periode';
    END IF;

    IF EXISTS (
        SELECT 1
        FROM panne_moto p
        WHERE p.id_moto = NEW.id_moto
          AND NEW.date_debut <= COALESCE(p.date_fin, '9999-12-31 23:59:59')
          AND NEW.date_fin >= p.date_debut
    ) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Cette moto est en panne pendant la periode de la tournee';
    END IF;
END$$

CREATE TRIGGER trg_tournee_regles_update
BEFORE UPDATE ON tournee
FOR EACH ROW
BEGIN
    IF EXISTS (
        SELECT 1
        FROM tournee t
        WHERE t.id_tournee <> NEW.id_tournee
          AND t.id_livreur = NEW.id_livreur
          AND DATE(t.date_debut) = DATE(NEW.date_debut)
          AND t.id_moto <> NEW.id_moto
    ) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Un livreur ne peut pas changer de moto pendant une meme journee';
    END IF;

    IF EXISTS (
        SELECT 1
        FROM tournee t
        WHERE t.id_tournee <> NEW.id_tournee
          AND t.id_livreur = NEW.id_livreur
          AND NEW.date_debut < t.date_fin
          AND NEW.date_fin > t.date_debut
    ) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Le livreur a deja une tournee pendant cette periode';
    END IF;

    IF EXISTS (
        SELECT 1
        FROM panne_moto p
        WHERE p.id_moto = NEW.id_moto
          AND NEW.date_debut <= COALESCE(p.date_fin, '9999-12-31 23:59:59')
          AND NEW.date_fin >= p.date_debut
    ) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Cette moto est en panne pendant la periode de la tournee';
    END IF;
END$$

-- Empêcher d'enregistrer une panne qui chevauche une tournée existante.
CREATE TRIGGER trg_panne_regles_insert
BEFORE INSERT ON panne_moto
FOR EACH ROW
BEGIN
    IF EXISTS (
        SELECT 1
        FROM tournee t
        WHERE t.id_moto = NEW.id_moto
          AND t.date_debut <= COALESCE(NEW.date_fin, '9999-12-31 23:59:59')
          AND t.date_fin >= NEW.date_debut
    ) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Cette moto a deja une tournee pendant cette periode';
    END IF;
END$$

-- Protéger l'historique des paramètres : INSERT pour toute modification future.
CREATE TRIGGER trg_parametre_salaire_no_update
BEFORE UPDATE ON parametre_salaire
FOR EACH ROW
BEGIN
    SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Historique protege : ajoutez un nouveau parametre';
END$$

CREATE TRIGGER trg_parametre_salaire_no_delete
BEFORE DELETE ON parametre_salaire
FOR EACH ROW
BEGIN
    SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Historique protege : suppression interdite';
END$$

DELIMITER ;
