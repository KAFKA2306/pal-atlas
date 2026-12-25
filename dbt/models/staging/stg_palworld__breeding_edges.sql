select
    cast(id as varchar) as edge_id,
    least(cast(parentA as varchar), cast(parentB as varchar)) as parent_a_id,
    greatest(cast(parentA as varchar), cast(parentB as varchar)) as parent_b_id,
    cast(child as varchar) as child_id,
    cast(intermediatePower as integer) as intermediate_power,
    cast(rule as varchar) as breeding_rule
from read_csv_auto('../neo4j/breeding_edges.csv', header=true)
