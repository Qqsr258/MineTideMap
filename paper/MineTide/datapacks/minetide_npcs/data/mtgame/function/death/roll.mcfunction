execute store result score #roll mtg.match run random value 1..1000000000
execute if score #roll mtg.match <= #threshold mtg.match run data modify storage mtgame:gear_risk choices append from storage mtgame:gear_risk eligible[-1]
data remove storage mtgame:gear_risk eligible[-1]
execute if data storage mtgame:gear_risk eligible[-1] run function mtgame:death/roll
