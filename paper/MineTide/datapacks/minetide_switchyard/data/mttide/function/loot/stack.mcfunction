$execute unless entity @s[type=minecraft:player] run return run summon minecraft:item ~ ~ ~ {Tags:["mtj.loot"],Item:{id:"minecraft:$(item)",count:$(count)},Health:5s}
$scoreboard players set #drop_left mt.vec $(count)
$function mttide:loot/give_stack {item:"$(item)"}
