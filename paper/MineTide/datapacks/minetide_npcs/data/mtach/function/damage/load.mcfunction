scoreboard objectives add mta.vitals dummy
scoreboard objectives add mta.dstat minecraft.custom:minecraft.damage_taken
scoreboard objectives add mta.astat minecraft.custom:minecraft.damage_absorbed
scoreboard objectives add mta.hit dummy
scoreboard players set #hundred mta.hit 100
scoreboard players reset * mta.vitals
execute unless score #gui mtn.sys matches 1.. as @a[tag=mtg.kitted] run function mtach:damage/sample
