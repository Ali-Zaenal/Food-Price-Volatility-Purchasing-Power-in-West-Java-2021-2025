select
    w.year,
    c.city_regency,
    w.min_wage,
    lag(w.min_wage) over (partition by c.city_regency order by w.year) as ly_wage,
    round(
      (w.min_wage - lag(w.min_wage) over (partition by c.city_regency order by w.year))/
      nullif(lag(w.min_wage) over (partition by c.city_regency order by w.year),0)* 100 ,2
    ) as YoY_pct
  from `min_wage` w
  join `city_dim` c
      on c.id=w.city_regency_id
  order by 1, 2
