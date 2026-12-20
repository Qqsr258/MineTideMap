function mtgate:fungus/c1/set1
function mtgate:fungus/a1/set0
scoreboard players add #fa1c1 mtg.rev 1
scoreboard players operation #fa1c1 mtg.beat = #clock mtg.sys
execute if entity @s[type=player] run function mtach:journal/open
return 1
