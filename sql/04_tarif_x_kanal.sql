-- Тариф × канал привлечения: число подписок, число и доля завершённых,
-- средняя длительность завершённой подписки в днях (считается только по завершённым).
-- Порядок строк — по названию тарифа, чтобы читать в привычном виде.

select p.plan_name, p.price_month, u.signup_channel, 
	count(s.subscription_id) as subs_total,
	sum(case when s.ended_on is not null then 1 else 0 end) as ended_sub,
	round((avg(s.ended_on is not null)* 100.0),2) as pct_ended,
	round(avg(julianday(s.ended_on) - julianday(s.started_on)),2) as avg_days_gone
from subscriptions s
	inner join plans p 
	on p.plan_id = s.plan_id
	inner join users u 
	on u.user_id = s.user_id
group by s.plan_id, u.signup_channel, p.plan_name, p.price_month
order by p.plan_name desc
