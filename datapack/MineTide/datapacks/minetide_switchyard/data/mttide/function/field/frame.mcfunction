scoreboard players add #epoch mt.field 1
scoreboard players set #last_player mt.field -1
scoreboard players set #mask mt.field 0
execute if score #na mt.gate matches 1 run scoreboard players add #mask mt.field 1
execute if score #nb mt.gate matches 1 run scoreboard players add #mask mt.field 2
execute if score #ea mt.gate matches 1 run scoreboard players add #mask mt.field 4
execute if score #eb mt.gate matches 1 run scoreboard players add #mask mt.field 8
execute if score #installed mt.roll matches 1 unless score #passable mt.roll matches 1 run scoreboard players add #mask mt.field 16
