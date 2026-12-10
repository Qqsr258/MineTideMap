# Paper supplies exact pre-hit health and absorption in its native event.
execute if score #gui mtn.sys matches 1.. run return 0
execute as @a[tag=mtg.member,tag=mtg.play,tag=mtg.kitted,tag=!mtg.down,tag=!mtg.watch,gamemode=!spectator] if score @s mtg.round = #round mtg.match run function mtach:damage/sample
