tag @s remove mtg.down
scoreboard players reset @s mtg.revive
scoreboard players operation @s mtg.guard = #elapsed mtg.match
scoreboard players add @s mtg.guard 99
function mtgame:kit/team_coat
gamemode adventure @s
function mtgame:kit/spawn
effect give @s minecraft:saturation 1 4 true
title @s actionbar {"translate":"minetide.text.f97c1d99e72c","fallback":"复活保护 · 5 秒","color":"aqua"}
