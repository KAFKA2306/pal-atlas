select
    r.pair_id,
    r.parent_a_id,
    pa.name_en as parent_a_name_en,
    r.parent_b_id,
    pb.name_en as parent_b_name_en,
    r.child_id,
    c.name_en as child_name_en,
    r.normal_child_id,
    r.is_special_override,
    r.effective_rule,
    r.intermediate_power,
    r.resolution_status,
    r.source_owner
from {{ ref('int_breeding_edges_resolved') }} as r
inner join {{ ref('dim_pals') }} as pa
    on r.parent_a_id = pa.pal_id
inner join {{ ref('dim_pals') }} as pb
    on r.parent_b_id = pb.pal_id
inner join {{ ref('dim_pals') }} as c
    on r.child_id = c.pal_id
