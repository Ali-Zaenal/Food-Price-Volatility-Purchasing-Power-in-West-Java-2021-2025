select
  format_date('%Y-%m', c.date) as month,
  ct.city_regency,
  min_wage_idr,
  cm.commodity_name,
  c.price, 
  w.currency,
  round(safe_divide(w.min_wage, c.price)* 100,2) as PPR,
  safe_divide(c.price, w.min_wage) as EIR
from `commodity_price` c
inner join `min_wage` w
  on w.city_regency_id=c.city_regency_id and extract(year from c.date) = w.year
join `city_dim` ct on ct.id=c.city_regency_id
join `commodity_dim` cm on cm.commodity_id=c.commodity_id
where c.price is not null
order by 1, 3
