$scoreboard players set @s $(objective) 0
$scoreboard players display name @s $(objective) {"text":"$(name)","color":"$(color)"}
$scoreboard players display numberformat @s $(objective) fixed {"text":"$(hp)/$(max) ♥","color":"red"}
