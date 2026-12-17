-- Доля завершённых подписок по каждому тарифу (от общего числа подписок на тариф).

select p.plan_name, count(s.subscription_id) as subs_total,
	sum(case when s.ended_on is not null then 1 else 0 end) as ended_sub,
	round(avg(s.ended_on is not null) * 100, 2) as pct_ended
from subscriptions s
	inner join plans p 
	on p.plan_id = s.plan_id
group by p.plan_name
order by pct_ended desc
