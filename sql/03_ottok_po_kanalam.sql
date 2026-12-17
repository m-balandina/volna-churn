with chan_minutes as (
	select u.signup_channel,
	round(avg(um.minutes), 2) as avg_min_per_month
	from users u
		inner join usage_monthly um
		on um.user_id = u.user_id
	group by u.signup_channel
),
chan_subs as (
	select u.signup_channel,
	count(s.subscription_id) as subs,
	sum(case when s.ended_on is not null then 1 else 0 end) as subs_gone,
	round(avg(s.ended_on is not null) * 100.0, 2) as pct_gone
	from subscriptions s
		inner join users u
		on u.user_id = s.user_id
	group by u.signup_channel
)
select c.signup_channel, c.subs, c.subs_gone, c.pct_gone, m.avg_min_per_month
from chan_subs c
	left join chan_minutes m
	on m.signup_channel = c.signup_channel
order by c.pct_gone desc
