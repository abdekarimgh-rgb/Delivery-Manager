## diagram
![ERD diagram](capture/ERD.png)

# Delivery Manager

## Description du projet

**Delivery Manager** est une application de gestion d'un service de livraison.

L'objectif est de concevoir une base de données fiable permettant de gérer les livreurs, d'enregistrer les livraisons, de suivre leur statut et d'exploiter les données grâce à des requêtes SQL.

Le projet utilise PHP pour la partie Back-End, MySQL pour la gestion de la base de données et PDO pour assurer une connexion sécurisée entre PHP et MySQL.

## Objectifs

- Gérer les informations des livreurs.
- Enregistrer les livraisons et leurs informations.
- Associer chaque livraison à un livreur.
- Suivre le statut des livraisons.
- Rechercher et filtrer les livraisons.
- Calculer des statistiques sur l'activité du service.
- Sécuriser les interactions avec la base de données.

## Technologies utilisées

| Technologie  | Utilisation                          |
| ------------ | ------------------------------------ |
| HTML5        | Structure des formulaires            |
| CSS3         | Mise en forme                        |
| PHP          | Logique Back-End                     |
| MySQL        | Gestion de la base de données        |
| PDO          | Connexion et requêtes sécurisées     |
| SQL          | Création et manipulation des données |
| Git & GitHub | Gestion du code source               |

## Structure de la base de données

La base de données s'appelle `delivery_service` et contient deux tables principales.

### 1. Table `couriers`

Stocke les informations des livreurs.

| Colonne      | Description                          |
| ------------ | ------------------------------------ |
| id           | Identifiant unique                   |
| name         | Nom complet du livreur               |
| phone        | Numéro de téléphone                  |
| vehicle_type | Type de véhicule (motorcycle ou car) |
| description  | Informations complémentaires         |

### 2. Table `deliveries`

Stocke les informations des livraisons.

| Colonne         | Description                    |
| --------------- | ------------------------------ |
| id              | Identifiant unique             |
| order_reference | Référence de la commande       |
| description     | Description de la commande     |
| amount          | Montant en DH                  |
| status          | Statut (pending ou delivered)  |
| delivery_date   | Date de livraison              |
| courier_id      | Identifiant du livreur associé |

### Relation entre les tables

## diagram
![ERD diagram](capture/ERD.png)

Une relation **One-to-Many (1\:N)** existe entre `couriers` et `deliveries`.

- Un livreur peut effectuer plusieurs livraisons.
- Une livraison est associée à un seul livreur.

## Fonctionnalités réalisées

### Gestion des données (CRUD)

- Création des livreurs et des livraisons.
- Consultation des données enregistrées.
- Modification d'une livraison.
- Suppression d'une livraison.

### Recherche et filtrage

- Affichage de toutes les livraisons.
- Filtrage par statut.
- Recherche par montant.
- Recherche entre deux dates.
- Recherche par livreur.
- Recherche par description.
- Tri par date ou par montant.
- Affichage des 5 livraisons les plus élevées.
- Affichage des 10 dernières livraisons.

### Statistiques

- Montant total des livraisons.
- Montant total des livraisons effectuées.
- Montant total des livraisons en attente.
- Nombre total de livraisons.
- Montant moyen des livraisons.
- Livraison avec le montant le plus élevé.
- Livraison avec le montant le moins élevé.
- Total et nombre des livraisons effectuées pendant un mois précis.

## Installation et configuration

### Prérequis

- PHP
- MySQL
- Serveur local PHP
- Git

### 1. Cloner le projet

```bash
git clone URL_DU_REPOSITORY
cd Delivery-Manager
```

### 2. Créer la base de données

Créer une base de données nommée :

```sql
CREATE DATABASE delivery_service;
```

### 3. Importer le fichier SQL

Exécuter le fichier `database.sql` pour créer les tables et insérer les données initiales.

### 4. Configurer la connexion PDO

Configurer les paramètres de connexion dans le fichier PHP :

```php
$host = "127.0.0.1";
$port = "3307";
$dbname = "delivery_service";
$charset = "utf8mb4";
```

Renseigner également les identifiants MySQL correspondants à votre environnement.

### 5. Lancer le serveur PHP

```bash
php -S localhost:8000
```

Ouvrir ensuite dans le navigateur :

```text
http://localhost:8000
```

## Sécurité

- Utilisation de PDO pour la connexion à MySQL.
- Utilisation de `prepare()` et `execute()` pour sécuriser les requêtes SQL.
- Récupération des données du formulaire avec `$_POST`.
- Validation des données avant leur insertion.
- Gestion des erreurs avec `try/catch`.

##
