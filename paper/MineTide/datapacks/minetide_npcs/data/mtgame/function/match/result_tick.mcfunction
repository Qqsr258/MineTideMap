function mtgame:arena/clear_arrows
scoreboard players remove #result mtg.match 1
execute if score #result mtg.match matches ..0 run function mtgame:match/reset
