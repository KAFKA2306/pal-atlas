with normal_edges as (
    select
        edge_id,
        parent_a_id,
        parent_b_id,
        child_id as normal_child_id,
        intermediate_power,
        breeding_rule
    from {{ ref('stg_palworld__breeding_edges') }}
),

special_edges as (
    select
        parent_a_id,
        parent_b_id,
        child_id as special_child_id,
        combo_kind,
        resolution_status,
        source_owner
    from {{ ref('stg_palworld__special_edges') }}
    qualify row_number() over (
        partition by parent_a_id, parent_b_id
        order by special_edge_id
    ) = 1
)

select
    n.parent_a_id || '::' || n.parent_b_id as pair_id,
    n.parent_a_id,
    n.parent_b_id,
    coalesce(s.special_child_id, n.normal_child_id) as child_id,
    n.normal_child_id,
    s.special_child_id is not null as is_special_override,
    case
        when s.special_child_id is not null then s.combo_kind
        else n.breeding_rule
    end as effective_rule,
    n.intermediate_power,
    s.resolution_status,
    s.source_owner
from normal_edges as n
left join special_edges as s
    on n.parent_a_id = s.parent_a_id
    and n.parent_b_id = s.parent_b_id
