with cv as (
  select
  cd.commodity_name as commodity_name,
  round(stddev(c.price)/avg(c.price)* 100,2) as cv
from `commodity_price` c
join `commodity_dim` cd on cd.commodity_id=c.commodity_id
group by 1
)

select
  commodity_name,
  round(avg(t.cv),2) as avg_cv
from cv t
group by 1
order by avg_cv desc
