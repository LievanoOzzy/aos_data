with source as (
    select *
    from {{ source('raw_event_data', 'all_events') }}
)


select
    event_name,
    try_to_date(
    case 
        when date like '%202%' then regexp_replace(date, '(st|nd|rd|th)', '')
        else concat(regexp_replace(date, '(st|nd|rd|th)', ''), ' 2025')
    end,
    'DD MON YYYY'
) as event_date,
    player_name,
    faction,
    try_cast(games_won as number) as games_won,
    try_cast(games_drawn as number) as games_drawn,
    try_cast(games_lost as number) as games_lost,
    list,
    try_cast(regexp_replace(faction_wr, '%', '') as number(5,2)) as faction_wr,
    try_cast(start_elo as number) as start_elo,
    try_cast(end_elo as number) as end_elo,
    try_cast(elo_change as number) as elo_change,
    battleplans
from source
where try_cast(games_won as number) is not null