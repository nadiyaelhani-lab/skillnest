# SkillNest

Catalogue de cours en ligne • nadiya_lab

SkillNest regroupe des cours gratuits et payants. Le catalogue initial comprend six catégories, 25 cours, huit formateurs, trois langues et trois niveaux. Parmi les 25 cours, cinq sont gratuits et quatre sont en brouillon.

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
foreach ($file in 'schema.sql','seeds.sql','crud.sql','queries.sql','statiscts.sql') {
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
SOURCE /tmp/seeds.sql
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

Les deux identifiants sont automatiques. Dans categories, le nom est obligatoire et unique, la description facultative et la date de création prend la date du jour.

Dans courses, seuls la note et la date de publication peuvent être absentes. Le titre, le résumé et le formateur décrivent le cours.

| Champ | Règle |
| --- | --- |
| level | debutant, intermediaire ou avance |
| language | fr par défaut, ar ou en |
| duration | Heures strictement positives |
| price | Montant en DH positif ou nul, initialement 0 |
| note | De 0 à 5 avec une décimale |
| enrolled | Nombre entier positif ou nul, initialement 0 |
| status | brouillon par défaut ou publie |

## Résultats après modification

Soft Skills est publié et reçoit une inscription. La remise de 20 % sur la catégorie Development ramène JavaScript à 240 DH. Le cours HTML est supprimé. Les tableaux en commentaire proviennent d’une session antérieure et peuvent différer des résultats obtenus sur une base neuve.

