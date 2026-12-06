# NYC Taxi Analytics — Azure + Databricks + dbt

Projet de data engineering : transformation de données de courses de taxi new-yorkais avec **dbt** sur **Azure Databricks**, selon une architecture en couches (staging → marts).

## Architecture

```
Azure (Resource Group)
├── ADLS Gen2 (Storage Account)        # stockage du data lake
└── Azure Databricks (Workspace)
     └── SQL Warehouse + Unity Catalog
          └── dbt
               ├── source   : samples.nyctaxi.trips
               ├── staging  : stg_nyctaxi_trips (nettoyage, typage)
               └── marts    : mart_daily_revenue, mart_zone_performance
```

## Stack
- Azure (provisionné via Azure CLI, voir `infra/setup_azure.ps1`)
- Databricks (SQL Warehouse, Unity Catalog)
- dbt-core + dbt-databricks
- GitHub Actions (CI : `dbt build` à chaque pull request)

## Lancer le projet

1. **Infra Azure** : `./infra/setup_azure.ps1` (après `az login`)
2. **Databricks** : créer un SQL Warehouse, puis récupérer `Server hostname` et `HTTP path` (Connection details) et générer un Personal Access Token.
3. **Environnement local** :
   ```powershell
   python -m venv .venv
   .venv\Scripts\Activate.ps1
   pip install -r requirements.txt
   $env:DATABRICKS_HOST="adb-xxxx.azuredatabricks.net"
   $env:DATABRICKS_HTTP_PATH="/sql/1.0/warehouses/xxxx"
   $env:DATABRICKS_TOKEN="dapi..."
   copy profiles.yml.example profiles.yml
   dbt debug --profiles-dir .
   dbt build --profiles-dir .
   ```
4. **Documentation** : `dbt docs generate --profiles-dir . ; dbt docs serve --profiles-dir .`

## Qualité des données
Tests dbt : `not_null`, `unique` et un test singulier (`tests/assert_revenue_is_positive.sql`).

## Coûts
Databricks et Azure sont facturés à l'usage : arrête le SQL Warehouse après usage et supprime le groupe de ressources (`az group delete --name rg-nyctaxi-dbt`).

## Pistes d'amélioration
- Ingestion Auto Loader depuis ADLS Gen2 (couche bronze)
- Orchestration avec Databricks Workflows
- Dashboard Databricks SQL ou Power BI sur les marts
