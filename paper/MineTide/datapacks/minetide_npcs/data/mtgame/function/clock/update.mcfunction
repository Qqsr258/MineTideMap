scoreboard players operation #clock_sec mtg.match = #elapsed mtg.match
scoreboard players operation #clock_sec mtg.match /= #ticks_per_sec mtg.match
scoreboard players operation #clock_next mtg.match = #clock_sec mtg.match
scoreboard players add #clock_next mtg.match 1
scoreboard players operation #clock_next mtg.match *= #ticks_per_sec mtg.match
execute if score #deadline mtg.match matches 1.. run scoreboard players operation #clock_left mtg.match = #clock_max mtg.match
execute if score #deadline mtg.match matches 1.. run scoreboard players operation #clock_left mtg.match -= #clock_sec mtg.match
execute if score #deadline mtg.match matches 1.. run scoreboard players operation #clock_sec mtg.match = #clock_left mtg.match
execute if score #deadline mtg.match matches 1.. store result bossbar mtgame:clock value run scoreboard players get #clock_sec mtg.match
scoreboard players operation #clock_min mtg.match = #clock_sec mtg.match
scoreboard players operation #clock_min mtg.match /= #secs_per_min mtg.match
scoreboard players operation #clock_sec mtg.match %= #secs_per_min mtg.match
execute if score #deadline mtg.match matches 1.. if score #clock_sec mtg.match matches ..9 run bossbar set mtgame:clock name [{"translate":"minetide.text.91524498f0b3","fallback":"对局剩余时间  "},{"score":{"name":"#clock_min","objective":"mtg.match"}},{"text":":0"},{"score":{"name":"#clock_sec","objective":"mtg.match"}}]
execute if score #deadline mtg.match matches 1.. if score #clock_sec mtg.match matches 10.. run bossbar set mtgame:clock name [{"translate":"minetide.text.91524498f0b3","fallback":"对局剩余时间  "},{"score":{"name":"#clock_min","objective":"mtg.match"}},{"text":":"},{"score":{"name":"#clock_sec","objective":"mtg.match"}}]
execute unless score #deadline mtg.match matches 1.. if score #clock_sec mtg.match matches ..9 run bossbar set mtgame:clock name [{"translate":"minetide.text.72830e233e10","fallback":"对局已用时间  "},{"score":{"name":"#clock_min","objective":"mtg.match"}},{"text":":0"},{"score":{"name":"#clock_sec","objective":"mtg.match"}}]
execute unless score #deadline mtg.match matches 1.. if score #clock_sec mtg.match matches 10.. run bossbar set mtgame:clock name [{"translate":"minetide.text.72830e233e10","fallback":"对局已用时间  "},{"score":{"name":"#clock_min","objective":"mtg.match"}},{"text":":"},{"score":{"name":"#clock_sec","objective":"mtg.match"}}]
bossbar set mtgame:clock players @a[tag=mtg.member]
