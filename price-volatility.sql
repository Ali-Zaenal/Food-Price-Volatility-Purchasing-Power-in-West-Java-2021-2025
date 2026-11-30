select
  format_date('%Y', c.date) as year,
  ct.city_regency,
  cd.commodity_name,
  min(c.price) as lowest_price,
  max(c.price) as highest_price,
  round(avg(c.price),0) as avg_price,
  round(stddev(c.price),2) as volatility,
  round(safe_divide(stddev(c.price),avg(c.price))* 100, 2) as cv
from `commodity_price` c
join `commodity_dim` cd on cd.commodity_id=c.commodity_id
join `city_dim` ct on ct.id=c.city_regency_id
group by 1, 2, 3
order by 1, 2
