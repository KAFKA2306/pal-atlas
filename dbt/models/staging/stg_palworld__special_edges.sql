select
    cast(id as varchar) as special_edge_id,
    least(cast(parentA as varchar), cast(parentB as varchar)) as parent_a_id,
    greatest(cast(parentA as varchar), cast(parentB as varchar)) as parent_b_id,
    cast(child as varchar) as child_id,
    cast(kind as varchar) as combo_kind,
    cast(status as varchar) as resolution_status,
    cast(sourceOwner as varchar) as source_owner
from read_csv_auto('../neo4j/special_edges.csv', header=true)
