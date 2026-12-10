execute if data storage mtgame:death item{id:"minecraft:emerald"} unless data storage mtgame:death item.components."minecraft:custom_name" if function mtach:player/ensure_participant if function mtach:delivery/spill run return 1
$summon minecraft:item ~ ~ ~ {Item:$(item),PickupDelay:10s}
