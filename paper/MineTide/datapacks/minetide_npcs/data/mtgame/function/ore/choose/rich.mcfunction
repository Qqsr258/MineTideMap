execute store result score #draw mt.ore run random value 1..100
execute if score #draw mt.ore matches ..30 run return -2
execute if score #draw mt.ore matches ..60 run return -3
execute if score #draw mt.ore matches ..80 run return -4
return -5
