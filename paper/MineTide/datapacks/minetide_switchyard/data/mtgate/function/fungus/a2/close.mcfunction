function mtgate:fungus/c2/set1
function mtgate:fungus/a2/set0
scoreboard players add #fa2c2 mtg.rev 1
scoreboard players operation #fa2c2 mtg.beat = #clock mtg.sys
execute if entity @s[type=player] run function mtach:journal/open
return 1
