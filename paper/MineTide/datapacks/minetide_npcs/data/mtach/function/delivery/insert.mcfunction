# Free the source slot first. There is room for the whole incoming stack even when the other stack is only partially compatible.
$item replace entity @s $(target) with air
$loot give @s loot {pools:[{rolls:1,entries:[{type:"minecraft:item",name:"minecraft:emerald",functions:[{function:"minecraft:set_components",components:$(components)},{function:"minecraft:set_count",count:$(count)}]}]}]}
