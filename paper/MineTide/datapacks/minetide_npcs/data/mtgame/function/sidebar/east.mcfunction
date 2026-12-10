scoreboard players set #size mtg.side 0
execute as @a[team=mt_east,tag=mtg.member,tag=mtg.play,tag=mtg.kitted,tag=!mtg.watch] unless entity @s[gamemode=spectator,tag=!mtg.down] if score @s mtg.round = #round mtg.match run scoreboard players add #size mtg.side 1
execute as @a[team=mt_east,tag=mtg.member,tag=mtg.play,tag=mtg.kitted,tag=!mtg.watch] unless entity @s[gamemode=spectator,tag=!mtg.down] if score @s mtg.round = #round mtg.match unless score @s mtg.sb_east matches 0 run scoreboard players set #east mtg.side -1
execute unless score #east mtg.side = #size mtg.side run scoreboard players reset * mtg.sb_east
scoreboard players operation #east mtg.side = #size mtg.side
execute as @a[team=mt_east,tag=mtg.member,tag=mtg.play,tag=mtg.kitted,tag=!mtg.watch] unless entity @s[gamemode=spectator,tag=!mtg.down] if score @s mtg.round = #round mtg.match at @s run function mtgame:sidebar/check_east
