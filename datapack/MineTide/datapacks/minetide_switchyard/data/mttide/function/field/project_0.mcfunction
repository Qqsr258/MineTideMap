scoreboard players operation #openlo mt.field = #lo mt.field
scoreboard players operation #openhi mt.field = #hi mt.field
scoreboard players remove #openlo mt.field 12
scoreboard players add #openhi mt.field 12
scoreboard players add #plane mt.field 50
execute unless score #startz mt.field >= #openlo mt.field run scoreboard players remove #plane mt.field 100
execute unless score #startz mt.field <= #openhi mt.field run scoreboard players remove #plane mt.field 100
scoreboard players operation #ahead mt.field = #plane mt.field
scoreboard players operation #ahead mt.field -= #startx mt.field
scoreboard players operation #total mt.field = #aimx mt.field
scoreboard players operation #total mt.field -= #startx mt.field
scoreboard players operation #across mt.field = #aimz mt.field
scoreboard players operation #across mt.field -= #startz mt.field
scoreboard players operation #along mt.field = #startz mt.field
execute if score #total mt.field >= #ahead mt.field unless score #total mt.field matches 0 run function mttide:field/interpolate
scoreboard players operation #along mt.field > #lo mt.field
scoreboard players operation #along mt.field < #hi mt.field
scoreboard players operation #aimx mt.field = #plane mt.field
scoreboard players operation #aimz mt.field = #along mt.field
