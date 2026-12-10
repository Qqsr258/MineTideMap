advancement revoke @s only mtach:delivery/pickup
execute store result score #can_rescue mtn.sys run function mtach:player/ensure_round
data modify storage mtach:delivery player set value {}
data modify storage mtach:delivery player.owner set from entity @s UUID
execute store result storage mtach:delivery player.round int 1 run scoreboard players get #round mtg.match
execute if entity @s[team=mt_north] run data modify storage mtach:delivery player.team set value "mt_north"
execute if entity @s[team=mt_east] run data modify storage mtach:delivery player.team set value "mt_east"
function mtach:delivery/collect
