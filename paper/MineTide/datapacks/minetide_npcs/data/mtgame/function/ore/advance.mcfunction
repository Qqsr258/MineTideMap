$scoreboard players add $(node) mt.ore 1
$execute unless score $(node) mt.ore matches 500.. run return 0
$execute if score $(node) mt.ore matches 500 run return run function mtgame:ore/attempt {node:"$(node)",zone:"$(zone)",chance:30}
$execute if score $(node) mt.ore matches 600 run return run function mtgame:ore/attempt {node:"$(node)",zone:"$(zone)",chance:40}
$execute if score $(node) mt.ore matches 700 run return run function mtgame:ore/attempt {node:"$(node)",zone:"$(zone)",chance:50}
$execute if score $(node) mt.ore matches 800 run return run function mtgame:ore/attempt {node:"$(node)",zone:"$(zone)",chance:60}
$execute if score $(node) mt.ore matches 900.. store result score $(node) mt.ore run function mtgame:ore/choose/$(zone)
