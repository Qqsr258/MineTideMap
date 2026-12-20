function mtgate:fungus/b1/set1
function mtgate:fungus/n1/set0
scoreboard players add #fb1n1 mtg.rev 1
scoreboard players operation #fb1n1 mtg.beat = #clock mtg.sys
execute if entity @s[type=player] run function mtach:journal/open
return 1
