scoreboard players set #total mt.wave 4
execute if score #batch mt.wave matches 1.. run scoreboard players set #total mt.wave 24
execute if score #pending mt.wave matches 1.. run scoreboard players operation #total mt.wave = #sent mt.wave
scoreboard players operation #total mt.wave += #pending mt.wave
