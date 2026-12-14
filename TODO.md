# TODO — TP Préparation Examen (Décembre 2026)

**Coopérative de livraison à moto, Antananarivo** — PHP Flight MVC, MySQL ou PostgreSQL

## Consignes de remplissage

- Ce fichier est à placer à la racine du dépôt Git du groupe, sous le nom `TODO.md`.
- Cocher chaque case terminée : `[ ]` devient `[x]`.
- Renseigner la colonne **Statut** : `À faire`, `En cours`, `Fait` ou `Bloqué`.
- Renseigner la colonne **Qui** avec le prénom de la personne responsable.
- Faire un commit à chaque étape cochée, puis pousser sur le dépôt (`git push`) afin de rendre l'avancement visible.
- Indiquer en dernière colonne le point bloquant éventuel ou une remarque courte.

## Identification du groupe

| Champ | Valeur |
| --- | --- |
| Étudiant 1 : nom, prénom | ANDRIANIRINA Toavina Philippe |
| Étudiant 1 : numéro étudiant | 4783 |
| Étudiant 1 : user Git | Toavina |
| Étudiant 2 : nom, prénom | ANDRIANJAFITREMA MAZAVA Dylan Isaia |
| Étudiant 2 : numéro étudiant | 4894 |
| Étudiant 2 : user Git | Dylan |
| SGBD choisi (MySQL ou PostgreSQL) |  |
| Lien du dépôt Git | https://github.com/andrianirinatoavina/FlightMoto |
| Date de dernière mise à jour |  |

## Avancement global

| Partie | Progression (cases cochées / total) |
| --- | --- |
| 0. Préparation | / 6 |
| 1. Conception de la base | / 8 |
| 2. Jeu de données de test | / 6 |
| 3. Saisie des tournées | / 5 |
| 4. Requêtes : bénéfices et rentabilité | / 6 |
| 5. Pannes et disponibilité | / 5 |
| 6. Salaire des livreurs | / 7 |
| 7. Application web (Flight MVC) | / 7 |
| 8. Finalisation | / 5 |

---

## 0. Préparation

| ✔       | Tâche                                                                      | Qui     | Statut  | Remarque |
| ------- | -------------------------------------------------------------------------- | ------- | ------- | -------- |
| \[ x \] | Dépôt Git créé et partagé avec l'enseignant                                | Toavina | Fait    |          |
| \[ x \] | Projet Flight MVC installé (`composer install`) et page d'accueil affichée | Dylan   | Fait    |          |
| \[ x \] | Structure MVC en place (`controllers`, `models`, `views`, `config`)        | Toavina | Fait    |          |
| \[ x \] | Connexion à la base configurée et testée                                   | Dylan   | A faire |          |
| \[ x \] | Répartition des tâches entre les deux membres du binôme                    | Toavina | Fait    |          |
| \[ x \] | Lecture complète du sujet et liste des questions au besoin                 | Dylan   | Fait    |          |

## 1. Conception de la base de données

| ✔ | Tâche | Qui | Statut | Remarque |
| --- | --- | --- | --- | --- |
| \[ \] | Règles de gestion listées (livreur change de moto d'un jour à l'autre, jamais en cours de tournée) |  | À faire |  |
| \[ \] | Modèle conceptuel de données (MCD) dessiné |  | À faire |  |
| \[ \] | Modèle logique de données (MLD) rédigé |  | À faire |  |
| \[ \] | Tables de référence : motos, livreurs, dépôts, zones de livraison |  | À faire |  |
| \[ \] | Distance en km définie par couple (dépôt de départ, zone de livraison) |  | À faire |  |
| \[ \] | Table des tournées : début, fin, recette, carburant, moto, livreur, dépôt, zone |  | À faire |  |
| \[ \] | Table des pannes de moto (date de début, date de fin) |  | À faire |  |
| \[ \] | Paramètres du salaire : versement minimum par moto, pourcentages 25 % et 8 % (historisés) |  | À faire |  |

Livrables de cette partie : schéma (image ou PDF) et script `create_tables.sql` dans le dépôt.

## 2. Jeu de données de test

| ✔ | Tâche | Qui | Statut | Remarque |
| --- | --- | --- | --- | --- |
| \[ \] | Script `insert_data.sql` créé |  | À faire |  |
| \[ \] | Au moins 4 motos et 4 livreurs |  | À faire |  |
| \[ \] | Au moins 2 dépôts et 4 zones (ex : Analakely, Ivandry) avec distances |  | À faire |  |
| \[ \] | Tournées réparties sur au moins 2 mois, avec plusieurs tournées par jour |  | À faire |  |
| \[ \] | Cas particuliers présents : un livreur sur deux motos à deux jours différents |  | À faire |  |
| \[ \] | Pannes insérées, dont une qui chevauche deux mois |  | À faire |  |

## 3. Saisie des tournées

| ✔ | Tâche | Qui | Statut | Remarque |
| --- | --- | --- | --- | --- |
| \[ \] | Formulaire de saisie : date et heure de début |  | À faire |  |
| \[ \] | Formulaire de saisie : date et heure de fin |  | À faire |  |
| \[ \] | Formulaire de saisie : montant de la recette (frais de livraison encaissés) |  | À faire |  |
| \[ \] | Formulaire de saisie : montant du carburant |  | À faire |  |
| \[ \] | Contrôle : un livreur ne change pas de moto en cours de tournée, et la fin est postérieure au début |  | À faire |  |

## 4. Requêtes : bénéfices et rentabilité

| ✔ | Tâche | Qui | Statut | Remarque |
| --- | --- | --- | --- | --- |
| \[ \] | 1. Liste par jour des motos et du livreur correspondant |  | À faire |  |
| \[ \] | 1.a Colonne « kilomètres effectués » |  | À faire |  |
| \[ \] | 1.b Colonne « montant recette » |  | À faire |  |
| \[ \] | 1.c Colonne « montant carburant » |  | À faire |  |
| \[ \] | 2. Total du montant bénéfice par moto, avec bénéfice = recette − carburant |  | À faire |  |
| \[ \] | 3. Total du montant bénéfice par jour |  | À faire |  |
| \[ \] | 4. Tournées les plus rentables par jour |  | À faire |  |

Livrable : fichier `requetes.sql` contenant les requêtes numérotées comme dans le sujet.

## 5. Pannes et disponibilité

| ✔ | Tâche | Qui | Statut | Remarque |
| --- | --- | --- | --- | --- |
| \[ \] | Saisie d'une période de panne pour une moto |  | À faire |  |
| \[ \] | 1. Motos disponibles à une date donnée (non en panne à cette date) |  | À faire |  |
| \[ \] | 2. Taux de pannes par mois et par moto, en pourcentage (base : 25 jours de travail par mois) |  | À faire |  |
| \[ \] | Cas testé : panne à cheval sur deux mois |  | À faire |  |
| \[ \] | Résultats vérifiés à la main sur un exemple |  | À faire |  |

## 6. Salaire des livreurs

| ✔ | Tâche | Qui | Statut | Remarque |
| --- | --- | --- | --- | --- |
| \[ \] | Saisie du versement minimum par moto |  | À faire |  |
| \[ \] | Versement du jour = total des recettes de la moto pour la journée |  | À faire |  |
| \[ \] | Règle : 25 % du versement si versement ≥ minimum |  | À faire |  |
| \[ \] | Règle : 8 % du versement si versement \< minimum |  | À faire |  |
| \[ \] | Pourcentages (25 % et 8 %) modifiables depuis l'application |  | À faire |  |
| \[ \] | Affichage du salaire journalier de chaque livreur |  | À faire |  |
| \[ \] | Vérification : après modification des pourcentages, les anciens salaires restent inchangés |  | À faire |  |

Indice de conception : conserver l'historique des paramètres avec une date d'application, ou enregistrer le pourcentage utilisé au moment du calcul.

## 7. Application web (Flight MVC)

| ✔ | Tâche | Qui | Statut | Remarque |
| --- | --- | --- | --- | --- |
| \[ \] | Routes définies et documentées |  | À faire |  |
| \[ \] | Page liste journalière motos / livreurs (requête 1) |  | À faire |  |
| \[ \] | Pages bénéfice par moto et bénéfice par jour (requêtes 2 et 3) |  | À faire |  |
| \[ \] | Page des tournées les plus rentables par jour (requête 4) |  | À faire |  |
| \[ \] | Pages pannes : saisie, motos disponibles, taux de pannes |  | À faire |  |
| \[ \] | Page salaire journalier et page de paramétrage des pourcentages |  | À faire |  |
| \[ \] | Navigation entre les pages (menu) |  | À faire |  |

## 8. Finalisation

| ✔ | Tâche | Qui | Statut | Remarque |
| --- | --- | --- | --- | --- |
| \[ \] | Application testée de bout en bout avec le jeu de données |  | À faire |  |
| \[ \] | Dépôt propre : `create_tables.sql`, `insert_data.sql`, `requetes.sql`, schéma, `README.md` |  | À faire |  |
| \[ \] | `README.md` : installation, identifiants de test, répartition du travail |  | À faire |  |
| \[ \] | Dernier commit poussé avant l'heure limite |  | À faire |  |
| \[ \] | Les deux membres du binôme sont capables d'expliquer toutes les requêtes |  | À faire |  |

---

## Journal de bord

| Date | Travail réalisé | Difficultés rencontrées | Prochaine étape |
| --- | --- | --- | --- |
|  |  |  |  |
|  |  |  |  |
|  |  |  |  |
