execute store result score #draw mt.ore run random value 1..100
execute if score #draw mt.ore matches ..50 run return -2
execute if score #draw mt.ore matches ..80 run return -3
execute if score #draw mt.ore matches ..95 run return -4
return -5
