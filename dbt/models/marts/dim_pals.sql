select
    pal_id,
    pal_order,
    name_en,
    name_ja,
    elements_raw,
    rarity,
    rarity_tier,
    breeding_rank,
    combi_priority,
    source_index,
    ignore_combi,
    source_id,
    image_file,
    image_delivery
from {{ ref('stg_palworld__pals') }}
