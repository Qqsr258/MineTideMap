execute store result score #draw mt.ore run random value 1..100
$execute if score #draw mt.ore matches 1..$(chance) store result score $(node) mt.ore run function mtgame:ore/choose/$(zone)
