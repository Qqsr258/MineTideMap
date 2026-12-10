scoreboard players add @s mtach.leave 0
scoreboard players operation @s mtach.seen = @s mtach.leave
function mtach:explore/death
function mtach:pvp/wins
execute if data storage mtach:gate pending[0] run function mtach:gate/claim
tag @s add mtach.sync
