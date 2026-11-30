select
  format_date('%Y-%m', c.date) as price_month,
  ct.city_regency,
  cd.commodity_name,
  c.price,
  lag(c.price) over (partition by ct.city_regency, cd.commodity_name order by c.date) as Lm_price,
  round(
    (c.price - lag(c.price) over (partition by ct.city_regency, cd.commodity_name order by c.date))/
    nullif(lag(c.price) over (partition by ct.city_regency, cd.commodity_name order by c.date),0)* 100,2) as price_change_pct_MoM
from `commodity_price` c
join `commodity_dim` cd on cd.commodity_id=c.commodity_id
join `city_dim` ct on ct.id=c.city_regency_id
where c.price is not null and commodity_name = "Large Red Chili"
order by price_change_pct_MoM desc
