# SkillNest

J’ai créé une base de données pour gérer des cours en ligne gratuits et payants. Elle contient au départ 25 cours répartis dans 6 catégories.

J’ai utilisé MySQL 8.0 avec Docker et j’ai lancé les commandes dans PowerShell 7.

## Comment la base est organisée

Une catégorie peut contenir plusieurs cours. Par exemple, HTML et CSS sont dans la catégorie Development. Chaque cours appartient à une seule catégorie.

[Voir mon diagramme sur dbdiagram.io](https://dbdiagram.io/d/SkillNest-6b201732772b821381183b1d)

### categories

Chaque catégorie a un identifiant automatique `id` (INT) et un nom unique `name` (VARCHAR(100)). Le champ `description` (TEXT) est facultatif. La date de création `created_at` (DATE) prend la date du jour par défaut.

### courses

- Chaque cours a un identifiant automatique `id` (INT). Le champ `category_id` (INT) le relie à sa catégorie.
- Le titre `title` (VARCHAR(150)), le résumé `description` (VARCHAR(255)) et le formateur `instructor` (VARCHAR(100)) sont obligatoires.
- Le niveau `level` et la langue `language` sont de type ENUM. Le français est la langue par défaut.
- La durée `duration` (DECIMAL(5,2)) est en heures et le prix `price` (DECIMAL(10,2)) en DH. Un cours gratuit coûte 0 DH.
- Le champ `note` (DECIMAL(2,1)) accepte une note de 0 à 5 ou une valeur vide. Le nombre d’inscrits `enrolled` (INT) commence à 0.
- Le champ `status` (ENUM) indique si le cours est en brouillon ou publié. La date de publication `publication_date` (DATE) est facultative.

## Lancer le projet

### 1. Démarrer MySQL avec Docker

Une fois Docker lancé, ouvre PowerShell 7 dans le dossier du projet. Choisis un mot de passe pour MySQL. Si le nom skillnest-db est déjà utilisé, change la valeur de $db.

```powershell
$db = "skillnest-db"
$env:MYSQL_ROOT_PASSWORD = Read-Host "Mot de passe local" -MaskInput
docker run -d --name $db --network none -e MYSQL_ROOT_PASSWORD mysql:8.0
Remove-Item Env:MYSQL_ROOT_PASSWORD
docker logs $db
```

### 2. Copier les scripts et se connecter

Attends que MySQL ait fini de démarrer. Lance ces commandes puis saisis ton mot de passe.

```powershell
foreach ($file in 'schema.sql','seed.sql','crud.sql','queries.sql','statiscts.sql') {
    docker cp $file "${db}:/tmp/$file"
}
docker exec -it $db mysql --default-character-set=utf8mb4 -uroot -p
```

### 3. Exécuter les scripts dans cet ordre dans MySQL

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

Lance `crud.sql` une seule fois pour éviter de répéter la remise. Par exemple, le prix du cours JavaScript passe de 300 à 240 DH après la réduction de 20 %.

## Captures du terminal

- [Liste des tables et structure de categories](docs/structure.png)
- [Structure de courses](docs/courses.png)
- [Statistiques](docs/statistiques.png)

nadiya_lab
