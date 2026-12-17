-- Причины отмены завершённых подписок: доля каждой причины внутри двух групп —
-- «family» (plan_id = 4, Семейный) и «other plans» (все остальные тарифы).
-- Доли считаются от числа завершённых подписок в своей группе, поэтому в сумме
-- по каждой группе дают 100%. 

with gone as 
(select s.cancel_reason,
	s.plan_id = 4 as is_family,
	count(*) as subs
	from subscriptions s
where s.ended_on is not null
group by s.cancel_reason, s.plan_id = 4
)
select cancel_reason,
	case when g.is_family then 'family' else 'other plans' end as plans,
	round(subs * 100.0 / sum(subs) over (partition by is_family), 2) as pct_plans
from gone g
order by cancel_reason, g.is_family
