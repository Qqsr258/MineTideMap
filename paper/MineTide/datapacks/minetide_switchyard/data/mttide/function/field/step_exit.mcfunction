scoreboard players set #route mt.ai 0
function mttide:field/source
execute if score #src mt.field matches ..-1 run return 0
scoreboard players set #near mt.field 0
scoreboard players set #last_player mt.field -1
scoreboard players set #tagged mt.field 0
execute if score @s mt.from matches 1 run function mttide:field/portal_1
execute unless score @s mt.from matches 1 run function mttide:field/portal_0
execute if score #boxed mt.field matches 1 if score #near mt.field matches 0 unless score #gx mt.field = #sx mt.field run return 0
execute if score #boxed mt.field matches 1 if score #near mt.field matches 0 unless score #gz mt.field = #sz mt.field run return 0
return run function mttide:field/plan
