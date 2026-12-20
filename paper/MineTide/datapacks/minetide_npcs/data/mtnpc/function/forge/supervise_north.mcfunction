execute if score #north mtn.smith_boost matches 1 run return run scoreboard players set @s mtn.rate 4
execute unless entity @a[team=mt_north,tag=mtg.play,tag=mtg.kitted,tag=!mtg.down,tag=!mtg.watch,gamemode=!spectator,distance=..6,limit=1] run return 0
scoreboard players set @s mtn.rate 2
execute unless entity @s[distance=..6,gamemode=!spectator,tag=!mtg.down] unless entity @s[tag=mtj.relay] run tag @s add mtj.relay
