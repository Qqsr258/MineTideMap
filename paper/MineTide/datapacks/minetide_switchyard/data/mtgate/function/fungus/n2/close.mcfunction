function mtgate:fungus/b2/set1
function mtgate:fungus/n2/set0
scoreboard players add #fb2n2 mtg.rev 1
scoreboard players operation #fb2n2 mtg.beat = #clock mtg.sys
execute if entity @s[type=player] run function mtach:journal/open
return 1
