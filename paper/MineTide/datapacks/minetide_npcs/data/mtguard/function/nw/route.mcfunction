execute as @a[tag=mtguard.target,limit=1] run function mtguard:player_position
data remove storage mtguard:run nav.to
data modify storage mtguard:run coords.post set value "nw"
function mtguard:nav/lookup with storage mtguard:run coords
execute unless data storage mtguard:run nav.to run return 0
execute store result score #to mtguard.work run data get storage mtguard:run nav.to
execute if score #to mtguard.work matches ..-1 run return 0
execute if score @s mtguard.node = #to mtguard.work run return 0
scoreboard players add #to mtguard.work 1
execute store result storage mtguard:run nav.end int 1 run scoreboard players get #to mtguard.work
execute store result storage mtguard:run nav.from int 1 run scoreboard players get @s mtguard.node
data modify storage mtguard:run nav.post set value "nw"
function mtguard:nav/plan with storage mtguard:run nav
