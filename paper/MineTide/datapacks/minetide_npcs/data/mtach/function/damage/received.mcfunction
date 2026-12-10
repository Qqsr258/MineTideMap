advancement revoke @s only mtach:damage/received
execute if score #gui mtn.sys matches 1.. run return 0
scoreboard players set #loss mta.hit 0
execute unless function mtach:damage/eligible run return run function mtach:damage/sample
scoreboard players operation #old mta.hit = @s mta.vitals
scoreboard players set #stat mta.hit 0
scoreboard players operation #stat mta.hit += @s mta.dstat
scoreboard players operation #stat mta.hit += @s mta.astat
scoreboard players operation #stat mta.hit *= #hundred mta.hit
# A newly loaded or newly joined participant may have no pre-hit observation yet.
# Even in that first hit, cap the statistic at the available health capacity.
execute unless score @s mta.vitals matches 0.. run function mtach:damage/initial
function mtach:damage/sample
scoreboard players operation #loss mta.hit = #old mta.hit
scoreboard players operation #loss mta.hit -= @s mta.vitals
# An intervening heal or absorption refresh can hide damage. The two vanilla stats
# round each component to a tenth of a point; prefer the actual vitals difference.
scoreboard players operation #gap mta.hit = #stat mta.hit
scoreboard players operation #gap mta.hit -= #loss mta.hit
execute if score @s mta.vitals matches 1.. unless score #gap mta.hit matches -100..100 run scoreboard players operation #loss mta.hit = #stat mta.hit
scoreboard players operation #side mta.hit = @s mtg.rside
