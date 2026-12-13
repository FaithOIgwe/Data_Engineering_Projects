{#
  Grain: one row per open deal. Built to be synced back into HubSpot (via Hightouch) so reps see data-quality
  flags on the deal record itself, instead of Sales Ops chasing them in a spreadsheet.

  One health_flag per deal, in priority order: a deal whose owner has left is the most urgent (nobody is
  working it), then a missing amount (it silently drops out of pipeline value), then a close date already in
  the past, then no movement for stale_deal_days. Everything is derived from fct_deals and dim_owners, so the
  definitions of stale and past-due stay in one place.
#}
select
    d.deal_id,
    d.deal_name,
    d.current_owner_id,
    o.owner_name                                         as current_owner_name,
    d.current_stage_id,
    d.current_stage_label,
    d.amount_usd,
    d.close_date,
    d.days_since_stage_change,
    d.is_stale,
    d.is_past_due,
    d.amount_usd is null                                 as is_amount_missing,
    not coalesce(o.is_active, false)                     as is_owner_inactive,
    case
        when not coalesce(o.is_active, false) then 'owner_left_company'
        when d.amount_usd is null              then 'missing_amount'
        when d.is_past_due                     then 'close_date_passed'
        when d.is_stale                        then 'stale_in_stage'
        else 'healthy'
    end                                                  as health_flag
from {{ ref('fct_deals') }} as d
left join {{ ref('dim_owners') }} as o
    on d.current_owner_id = o.owner_id
where d.deal_status = 'Open'
