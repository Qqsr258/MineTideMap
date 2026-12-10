execute store result score @s mta.vitals run data get entity @s Health 1000
execute store result score #abs mta.hit run data get entity @s AbsorptionAmount 1000
scoreboard players operation @s mta.vitals += #abs mta.hit
scoreboard players set @s mta.dstat 0
scoreboard players set @s mta.astat 0
