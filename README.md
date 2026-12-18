# SkillNest

Catalogue de cours en ligne • nadiya_lab

SkillNest regroupe des cours gratuits et payants. Le catalogue initial comprend six catégories, 25 cours, huit formateurs, trois langues et trois niveaux. Parmi les 25 cours, cinq sont gratuits et quatre sont en brouillon.

## Technologies

MySQL 8.0.46 stocke le catalogue. Docker isole le serveur et PowerShell 7 permet de piloter le conteneur et le client MySQL. Git et GitHub conservent les versions et les demandes de fusion.

## Ordre d’exécution

Dans une seule session MySQL, lancer les scripts dans cet ordre.

| Étape | Script | Rôle |
| --- | --- | --- |
| 1 | [schema.sql](schema.sql) | Recréer la base, sélectionner skillnest et définir les contraintes. |
| 2 | [seed.sql](seed.sql) | Insérer les catégories avant les cours qui les référencent. |
| 3 | [crud.sql](crud.sql) | Ajouter et publier Soft Skills, enregistrer une inscription, appliquer la remise et retirer HTML. |
| 4 | [queries.sql](queries.sql) | Consulter le catalogue, filtrer les cours et trier les résultats. |
| 5 | [statiscts.sql](statiscts.sql) | Calculer les tarifs, les inscriptions et les publications par formateur. |

## Démonstration dans PowerShell

Environnement testé avec Docker et MySQL 8.0.46. Depuis la racine du dépôt, choisir un nom de conteneur libre. Si `skillnest-db` existe déjà, utiliser un autre nom pour protéger ses données.

```powershell
$db = "skillnest-db"
$env:MYSQL_ROOT_PASSWORD = Read-Host "Mot de passe local" -MaskInput
docker run -d --name $db --network none -e MYSQL_ROOT_PASSWORD mysql:8.0
Remove-Item Env:MYSQL_ROOT_PASSWORD
docker logs $db
```

Attendre le démarrage définitif de MySQL puis copier les scripts et ouvrir le client.

```powershell
foreach ($file in 'schema.sql','seed.sql','crud.sql','queries.sql','statiscts.sql') {
    docker cp $file "${db}:/tmp/$file"
}
docker exec -it $db mysql --default-character-set=utf8mb4 -uroot -p
```

**Attention** — le premier script supprime et recrée la base skillnest. Exécuter la séquence sur une instance de démonstration uniquement.

```sql
-- Créer la structure.
SOURCE /tmp/schema.sql
-- Contrôler les tables.
SHOW TABLES;
-- Vérifier la catégorie.
DESCRIBE categories;
-- Vérifier le cours.
DESCRIBE courses;
-- Charger les données.
SOURCE /tmp/seed.sql
-- Modifier le catalogue une seule fois.
SOURCE /tmp/crud.sql
-- Consulter les résultats.
SOURCE /tmp/queries.sql
-- Calculer les statistiques.
SOURCE /tmp/statiscts.sql
```

Pour vérifier les lignes avant chaque modification, exécuter les instructions de crud.sql une par une à la place de sa commande SOURCE. Répéter la promotion appliquerait une seconde remise. Les trois tests d’erreur commentés se lancent séparément.

## Modèle relationnel

Une catégorie peut accueillir zéro à plusieurs cours. Chaque cours référence exactement une catégorie. MySQL bloque la suppression d’une catégorie occupée et répercute les changements de son identifiant.

[Voir le diagramme SkillNest sur dbdiagram.io](https://dbdiagram.io/d/SkillNest-6b201732772b821381183b1d)

[Modèle DBML à importer dans dbdiagram.io](docs/skillnest.dbml)

```mermaid
erDiagram
    categories ||--o{ courses : regroupe
    categories {
        INT id PK
        VARCHAR(100) name UK
        TEXT description
        DATE created_at
    }
    courses {
        INT id PK
        VARCHAR(150) title
        VARCHAR(255) description
        VARCHAR(100) instructor
        ENUM level
        ENUM language
        DECIMAL(5,2) duration
        DECIMAL(10,2) price
        DECIMAL(2,1) note
        INT enrolled
        ENUM status
        DATE publication_date
        INT category_id FK
    }
```

### categories

| Colonne | Type SQL | Rôle et contraintes |
| --- | --- | --- |
| id | INT | Clé primaire auto-incrémentée |
| name | VARCHAR(100) | Nom obligatoire et unique |
| description | TEXT | Présentation facultative |
| created_at | DATE | Date du jour par défaut, valeur nulle autorisée |

### courses

Seules les colonnes note et publication_date acceptent NULL.

| Colonne | Type SQL | Rôle et contraintes |
| --- | --- | --- |
| id | INT | Clé primaire auto-incrémentée |
| title | VARCHAR(150) | Titre du cours |
| description | VARCHAR(255) | Résumé |
| instructor | VARCHAR(100) | Nom du formateur |
| level | ENUM | debutant, intermediaire ou avance |
| language | ENUM | fr par défaut, ar ou en |
| duration | DECIMAL(5,2) | Durée en heures strictement positive |
| price | DECIMAL(10,2) | Prix en DH positif ou nul, 0 par défaut |
| note | DECIMAL(2,1) | Évaluation de 0 à 5 |
| enrolled | INT | Nombre d’inscrits positif ou nul, 0 par défaut |
| status | ENUM | brouillon par défaut ou publie |
| publication_date | DATE | Date de publication |
| category_id | INT | Clé étrangère vers categories.id, ON DELETE RESTRICT et ON UPDATE CASCADE |

## Résultats après modification

Soft Skills est publié et reçoit une inscription. La remise de 20 % sur la catégorie Development ramène JavaScript à 240 DH. Le cours HTML est supprimé. Les tableaux en commentaire proviennent d’une session antérieure et peuvent différer des résultats obtenus sur une base neuve.

Sur une base neuve, il reste 25 cours, dont 21 publiés et 4 gratuits. Une inscription à 99 DH donne un chiffre d’affaires théorique de 99 DH. Aucune note n’est fournie dans les données initiales. Le classement des cinq premiers cours ne permet donc pas encore de distinguer les meilleurs.

## Captures du terminal

### Tables et structure de categories

![SHOW TABLES et DESCRIBE categories](docs/structure.png)

### Structure de courses

![DESCRIBE courses avec les clés et les valeurs par défaut](docs/courses.png)

### Catalogue après exécution de crud.sql

![Effectifs et formateurs ayant publié au moins trois cours](docs/statistiques.png)

## Suivi du projet

[Historique des commits](https://github.com/nadiyaelhani-lab/skillnest/commits/main/) · [Demandes de fusion documentées](https://github.com/nadiyaelhani-lab/skillnest/pulls?q=is%3Apr)
