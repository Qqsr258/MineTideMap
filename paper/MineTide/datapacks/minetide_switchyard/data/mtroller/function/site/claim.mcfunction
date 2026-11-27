execute unless function mtroller:site/markers run return 0
execute if function mtroller:site/empty run function mtroller:site/build
execute unless function mtroller:site/prebuilt run return 0
scoreboard players set #installed mt.roll 1
scoreboard players set #left mt.roll 0
scoreboard players set #remaining mt.roll 0
scoreboard players set #passable mt.roll 0
scoreboard players set #dirty mt.roll 0
return 1
