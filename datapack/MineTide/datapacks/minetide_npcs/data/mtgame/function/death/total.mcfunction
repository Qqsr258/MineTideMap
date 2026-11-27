execute store result score #stack mtg.match run data get storage mtgame:death counts[-1].count
scoreboard players operation #drop mtg.match += #stack mtg.match
data remove storage mtgame:death counts[-1]
execute if data storage mtgame:death counts[-1] run function mtgame:death/total
