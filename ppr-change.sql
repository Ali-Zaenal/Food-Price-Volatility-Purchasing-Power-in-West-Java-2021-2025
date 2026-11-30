with ppr as (
  select
    cast(format_date('%Y', c.date) as int64) as year,
    cm.commodity_name,
    round(safe_divide(w.min_wage, c.price)* 100,2) as PPR,
    round(safe_divide(c.price, w.min_wage)*100,2) as EIR
  from `commodity_price` c
  inner join `min_wage` w
    on w.city_regency_id=c.city_regency_id and extract(year from c.date) = w.year
  join `.city_dim` ct on ct.id=c.city_regency_id
  join `commodity_dim` cm on cm.commodity_id=c.commodity_id
),

avg_2021_2025 as (
select
  commodity_name,
  avg(case when year = 2021 then ppr.PPR end) as avg_PPR_2021,
  avg(case when year = 2025 then ppr.PPR end) as avg_PPR_2025,

from ppr
where year in (2021, 2025)
group by 1
)

select
  commodity_name,
  round(avg_PPR_2021, 2) as avg_ppr_2021,
  round(avg_PPR_2025, 2) as avg_ppr_2025,
  round(
    safe_divide(avg_PPR_2025-avg_PPR_2021, avg_PPR_2021)* 100, 2
  ) as ppr_change_pct
from avg_2021_2025
