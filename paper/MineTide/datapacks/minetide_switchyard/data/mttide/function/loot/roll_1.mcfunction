execute store result score #loot mt.vec run random value 1..30000
execute if score #loot mt.vec matches 1..10000 run function mttide:loot/buckets
