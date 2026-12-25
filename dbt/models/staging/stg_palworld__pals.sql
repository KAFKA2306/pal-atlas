select
    cast(id as varchar) as pal_id,
    cast("order" as integer) as pal_order,
    cast(nameEn as varchar) as name_en,
    cast(nameJa as varchar) as name_ja,
    cast(elements as varchar) as elements_raw,
    cast(rarity as integer) as rarity,
    cast(rarityTier as varchar) as rarity_tier,
    cast(breedingRank as integer) as breeding_rank,
    cast(combiPriority as integer) as combi_priority,
    cast(sourceIndex as integer) as source_index,
    cast(ignoreCombi as boolean) as ignore_combi,
    cast(sourceId as varchar) as source_id,
    cast(imageFile as varchar) as image_file,
    cast(imageDelivery as varchar) as image_delivery
from read_csv_auto('../neo4j/pals.csv', header=true)
