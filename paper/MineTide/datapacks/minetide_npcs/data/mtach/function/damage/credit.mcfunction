execute unless score #loss mta.hit matches 1.. run return 0
execute unless function mtach:damage/eligible run return 0
execute if score @s mtg.rside = #side mta.hit run return 0
scoreboard players add @s mtach.dmg 0
scoreboard players operation @s mtach.dmg += #loss mta.hit
execute if score @s mtach.dmg matches ..-1 run scoreboard players set @s mtach.dmg 2147483647
function mtach:progress/damage
