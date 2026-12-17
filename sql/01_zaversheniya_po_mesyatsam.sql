-- Завершения по месяцам.

select strftime('%Y-%m', s.ended_on) as month_ended,
  count(s.subscription_id) as ended_subs 
  from subscriptions s
where s.ended_on is not null
group by month_ended
order by month_ended asc
