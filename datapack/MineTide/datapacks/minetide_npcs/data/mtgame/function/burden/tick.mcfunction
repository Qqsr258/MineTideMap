scoreboard players operation #refresh mtg.kg = #elapsed mtg.match
scoreboard players operation #refresh mtg.kg %= #ticks_per_sec mtg.match
execute as @a[tag=mtg.play,tag=mtg.kitted,tag=!mtg.down,gamemode=!spectator] run function mtgame:burden/weigh
