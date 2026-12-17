scoreboard objectives add mt.gate dummy
scoreboard objectives add mt.tool trigger
scoreboard objectives add mt.status trigger
scoreboard objectives add mtg.cool dummy
scoreboard objectives add mtg.issue dummy
scoreboard objectives add mtg.sys dummy
scoreboard objectives add mtg.work dummy
scoreboard objectives add mtg.panel dummy
scoreboard objectives add mtg.rev dummy
scoreboard objectives add mtg.beat dummy
scoreboard objectives add mtg.last dummy
execute if score #dual_schema mt.gate matches 1 in minecraft:overworld run function mtgate:shaft/migrate_pairs
execute unless score #dual_schema mt.gate matches 2 in minecraft:overworld run function mtgate:shaft/initial
function mtgate:shaft/mask
execute as @a[scores={mtg.work=1..}] run function mtgate:work/cancel
scoreboard players add #clock mtg.sys 2
scoreboard players set #pulse mtg.sys 19
