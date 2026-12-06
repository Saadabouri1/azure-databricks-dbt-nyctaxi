-- Test singulier : échoue si une ligne retourne un chiffre d'affaires négatif ou nul.
select trip_date, total_revenue
from {{ ref('mart_daily_revenue') }}
where total_revenue <= 0
