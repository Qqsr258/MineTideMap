scoreboard players operation #travelx mt.field = #px mt.vec
scoreboard players operation #travelx mt.field -= @s mt.frx
scoreboard players operation #travelz mt.field = #pz mt.vec
scoreboard players operation #travelz mt.field -= @s mt.frz
execute if score @s mt.ftrial matches 0 if score #travelx mt.field matches 30.. run scoreboard players set #refresh mt.field 1
execute if score @s mt.ftrial matches 1 if score #travelx mt.field matches ..-30 run scoreboard players set #refresh mt.field 1
execute if score @s mt.ftrial matches 2 if score #travelz mt.field matches 30.. run scoreboard players set #refresh mt.field 1
execute if score @s mt.ftrial matches 3 if score #travelz mt.field matches ..-30 run scoreboard players set #refresh mt.field 1
execute if score @s mt.ftrial matches 4 unless score #travelx mt.field matches -29..29 run scoreboard players set #refresh mt.field 1
execute if score @s mt.ftrial matches 4 unless score #travelz mt.field matches -29..29 run scoreboard players set #refresh mt.field 1
