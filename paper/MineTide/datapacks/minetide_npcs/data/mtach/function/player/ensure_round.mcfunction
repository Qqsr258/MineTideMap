execute if entity @s[tag=mtg.down] run return 0
execute if entity @s[gamemode=spectator] run return 0
return run function mtach:player/ensure_participant
