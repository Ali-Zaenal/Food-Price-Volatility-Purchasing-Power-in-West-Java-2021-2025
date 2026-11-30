
with cv as (
  select
  format_date('%Y', c.date) as year,
  ct.city_regency as city_regency,
  cd.commodity_name as commodity_name,
  round(stddev(c.price)/avg(c.price)* 100,2) as cv
from `commodity_price` c
join `commodity_dim` cd on cd.commodity_id=c.commodity_id
join `city_dim` ct on ct.id=c.city_regency_id
group by 1, 2, 3
)

select
  year,
  city_regency,
  commodity_name,
  round(avg(t.cv),2) as avg_cv
from cv t
where commodity_name = "Large Red Chili"
group by 1,2,3
order by avg_cv desc
