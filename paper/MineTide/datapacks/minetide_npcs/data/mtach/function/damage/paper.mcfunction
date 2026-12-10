execute unless score #gui mtn.sys matches 1.. run return 0
execute unless function mtach:damage/eligible run return 0
scoreboard players operation #side mta.hit = @s mtg.rside
$scoreboard players set #loss mta.hit $(loss)
$execute as $(attacker) run function mtach:damage/credit
