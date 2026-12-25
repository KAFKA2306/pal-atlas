with child_stats as (
    select
        child_id as pal_id,
        count(*) as pairs_producing_child,
        sum(case when is_special_override then 1 else 0 end) as special_pairs_producing_child,
        sum(case when not is_special_override then 1 else 0 end) as normal_pairs_producing_child
    from {{ ref('fct_breeding_outcomes') }}
    group by child_id
),

parent_stats as (
    select
        pal_id,
        count(distinct pair_id) as pairs_as_parent
    from (
        select pair_id, parent_a_id as pal_id from {{ ref('fct_breeding_outcomes') }}
        union all
        select pair_id, parent_b_id as pal_id from {{ ref('fct_breeding_outcomes') }}
    )
    group by pal_id
)

select
    p.pal_id,
    p.name_en,
    p.name_ja,
    p.rarity_tier,
    p.breeding_rank,
    coalesce(cs.pairs_producing_child, 0) as pairs_producing_child,
    coalesce(cs.special_pairs_producing_child, 0) as special_pairs_producing_child,
    coalesce(cs.normal_pairs_producing_child, 0) as normal_pairs_producing_child,
    coalesce(ps.pairs_as_parent, 0) as pairs_as_parent
from {{ ref('dim_pals') }} as p
left join child_stats as cs
    on p.pal_id = cs.pal_id
left join parent_stats as ps
    on p.pal_id = ps.pal_id
