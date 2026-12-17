execute if score #frich1 mt.ore matches 0.. run function mtgame:ore/advance {node:"#frich1",zone:"rich"}
execute if score #frich1 mt.ore matches -1 in minecraft:overworld positioned 79 78 13 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #frich1 mt.ore 0
execute if score #frich1 mt.ore matches -1 if score #frich1 mt.ore.idle matches ..1799 run scoreboard players add #frich1 mt.ore.idle 1
execute if score #frich1 mt.ore matches -1 if score #frich1 mt.ore.idle matches 1800.. in minecraft:overworld positioned 79 78 13 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #frich1 mt.ore run function mtgame:ore/choose/rich
execute if score #frich1 mt.ore matches -5..-2 in minecraft:overworld positioned 79 78 13 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#frich1"}
execute if score #frich2 mt.ore matches 0.. run function mtgame:ore/advance {node:"#frich2",zone:"rich"}
execute if score #frich2 mt.ore matches -1 in minecraft:overworld positioned 75 79 14 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #frich2 mt.ore 0
execute if score #frich2 mt.ore matches -1 if score #frich2 mt.ore.idle matches ..1799 run scoreboard players add #frich2 mt.ore.idle 1
execute if score #frich2 mt.ore matches -1 if score #frich2 mt.ore.idle matches 1800.. in minecraft:overworld positioned 75 79 14 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #frich2 mt.ore run function mtgame:ore/choose/rich
execute if score #frich2 mt.ore matches -5..-2 in minecraft:overworld positioned 75 79 14 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#frich2"}
execute if score #frich3 mt.ore matches 0.. run function mtgame:ore/advance {node:"#frich3",zone:"rich"}
execute if score #frich3 mt.ore matches -1 in minecraft:overworld positioned 70 77 16 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #frich3 mt.ore 0
execute if score #frich3 mt.ore matches -1 if score #frich3 mt.ore.idle matches ..1799 run scoreboard players add #frich3 mt.ore.idle 1
execute if score #frich3 mt.ore matches -1 if score #frich3 mt.ore.idle matches 1800.. in minecraft:overworld positioned 70 77 16 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #frich3 mt.ore run function mtgame:ore/choose/rich
execute if score #frich3 mt.ore matches -5..-2 in minecraft:overworld positioned 70 77 16 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#frich3"}
execute if score #frich4 mt.ore matches 0.. run function mtgame:ore/advance {node:"#frich4",zone:"rich"}
execute if score #frich4 mt.ore matches -1 in minecraft:overworld positioned 67 78 18 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #frich4 mt.ore 0
execute if score #frich4 mt.ore matches -1 if score #frich4 mt.ore.idle matches ..1799 run scoreboard players add #frich4 mt.ore.idle 1
execute if score #frich4 mt.ore matches -1 if score #frich4 mt.ore.idle matches 1800.. in minecraft:overworld positioned 67 78 18 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #frich4 mt.ore run function mtgame:ore/choose/rich
execute if score #frich4 mt.ore matches -5..-2 in minecraft:overworld positioned 67 78 18 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#frich4"}
execute if score #frich5 mt.ore matches 0.. run function mtgame:ore/advance {node:"#frich5",zone:"rich"}
execute if score #frich5 mt.ore matches -1 in minecraft:overworld positioned 71 78 26 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #frich5 mt.ore 0
execute if score #frich5 mt.ore matches -1 if score #frich5 mt.ore.idle matches ..1799 run scoreboard players add #frich5 mt.ore.idle 1
execute if score #frich5 mt.ore matches -1 if score #frich5 mt.ore.idle matches 1800.. in minecraft:overworld positioned 71 78 26 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #frich5 mt.ore run function mtgame:ore/choose/rich
execute if score #frich5 mt.ore matches -5..-2 in minecraft:overworld positioned 71 78 26 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#frich5"}
execute if score #frich6 mt.ore matches 0.. run function mtgame:ore/advance {node:"#frich6",zone:"rich"}
execute if score #frich6 mt.ore matches -1 in minecraft:overworld positioned 74 78 73 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #frich6 mt.ore 0
execute if score #frich6 mt.ore matches -1 if score #frich6 mt.ore.idle matches ..1799 run scoreboard players add #frich6 mt.ore.idle 1
execute if score #frich6 mt.ore matches -1 if score #frich6 mt.ore.idle matches 1800.. in minecraft:overworld positioned 74 78 73 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #frich6 mt.ore run function mtgame:ore/choose/rich
execute if score #frich6 mt.ore matches -5..-2 in minecraft:overworld positioned 74 78 73 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#frich6"}
execute if score #frich7 mt.ore matches 0.. run function mtgame:ore/advance {node:"#frich7",zone:"rich"}
execute if score #frich7 mt.ore matches -1 in minecraft:overworld positioned 70 79 74 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #frich7 mt.ore 0
execute if score #frich7 mt.ore matches -1 if score #frich7 mt.ore.idle matches ..1799 run scoreboard players add #frich7 mt.ore.idle 1
execute if score #frich7 mt.ore matches -1 if score #frich7 mt.ore.idle matches 1800.. in minecraft:overworld positioned 70 79 74 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #frich7 mt.ore run function mtgame:ore/choose/rich
execute if score #frich7 mt.ore matches -5..-2 in minecraft:overworld positioned 70 79 74 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#frich7"}
execute if score #frich8 mt.ore matches 0.. run function mtgame:ore/advance {node:"#frich8",zone:"rich"}
execute if score #frich8 mt.ore matches -1 in minecraft:overworld positioned 68 77 84 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #frich8 mt.ore 0
execute if score #frich8 mt.ore matches -1 if score #frich8 mt.ore.idle matches ..1799 run scoreboard players add #frich8 mt.ore.idle 1
execute if score #frich8 mt.ore matches -1 if score #frich8 mt.ore.idle matches 1800.. in minecraft:overworld positioned 68 77 84 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #frich8 mt.ore run function mtgame:ore/choose/rich
execute if score #frich8 mt.ore matches -5..-2 in minecraft:overworld positioned 68 77 84 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#frich8"}
execute if score #frich9 mt.ore matches 0.. run function mtgame:ore/advance {node:"#frich9",zone:"rich"}
execute if score #frich9 mt.ore matches -1 in minecraft:overworld positioned 74 78 89 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #frich9 mt.ore 0
execute if score #frich9 mt.ore matches -1 if score #frich9 mt.ore.idle matches ..1799 run scoreboard players add #frich9 mt.ore.idle 1
execute if score #frich9 mt.ore matches -1 if score #frich9 mt.ore.idle matches 1800.. in minecraft:overworld positioned 74 78 89 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #frich9 mt.ore run function mtgame:ore/choose/rich
execute if score #frich9 mt.ore matches -5..-2 in minecraft:overworld positioned 74 78 89 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#frich9"}
execute if score #frich10 mt.ore matches 0.. run function mtgame:ore/advance {node:"#frich10",zone:"rich"}
execute if score #frich10 mt.ore matches -1 in minecraft:overworld positioned 83 79 14 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #frich10 mt.ore 0
execute if score #frich10 mt.ore matches -1 if score #frich10 mt.ore.idle matches ..1799 run scoreboard players add #frich10 mt.ore.idle 1
execute if score #frich10 mt.ore matches -1 if score #frich10 mt.ore.idle matches 1800.. in minecraft:overworld positioned 83 79 14 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #frich10 mt.ore run function mtgame:ore/choose/rich
execute if score #frich10 mt.ore matches -5..-2 in minecraft:overworld positioned 83 79 14 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#frich10"}
execute if score #frich11 mt.ore matches 0.. run function mtgame:ore/advance {node:"#frich11",zone:"rich"}
execute if score #frich11 mt.ore matches -1 in minecraft:overworld positioned 87 78 14 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #frich11 mt.ore 0
execute if score #frich11 mt.ore matches -1 if score #frich11 mt.ore.idle matches ..1799 run scoreboard players add #frich11 mt.ore.idle 1
execute if score #frich11 mt.ore matches -1 if score #frich11 mt.ore.idle matches 1800.. in minecraft:overworld positioned 87 78 14 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #frich11 mt.ore run function mtgame:ore/choose/rich
execute if score #frich11 mt.ore matches -5..-2 in minecraft:overworld positioned 87 78 14 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#frich11"}
execute if score #frich12 mt.ore matches 0.. run function mtgame:ore/advance {node:"#frich12",zone:"rich"}
execute if score #frich12 mt.ore matches -1 in minecraft:overworld positioned 90 79 16 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #frich12 mt.ore 0
execute if score #frich12 mt.ore matches -1 if score #frich12 mt.ore.idle matches ..1799 run scoreboard players add #frich12 mt.ore.idle 1
execute if score #frich12 mt.ore matches -1 if score #frich12 mt.ore.idle matches 1800.. in minecraft:overworld positioned 90 79 16 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #frich12 mt.ore run function mtgame:ore/choose/rich
execute if score #frich12 mt.ore matches -5..-2 in minecraft:overworld positioned 90 79 16 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#frich12"}
execute if score #frich13 mt.ore matches 0.. run function mtgame:ore/advance {node:"#frich13",zone:"rich"}
execute if score #frich13 mt.ore matches -1 in minecraft:overworld positioned 93 77 18 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #frich13 mt.ore 0
execute if score #frich13 mt.ore matches -1 if score #frich13 mt.ore.idle matches ..1799 run scoreboard players add #frich13 mt.ore.idle 1
execute if score #frich13 mt.ore matches -1 if score #frich13 mt.ore.idle matches 1800.. in minecraft:overworld positioned 93 77 18 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #frich13 mt.ore run function mtgame:ore/choose/rich
execute if score #frich13 mt.ore matches -5..-2 in minecraft:overworld positioned 93 77 18 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#frich13"}
execute if score #frich14 mt.ore matches 0.. run function mtgame:ore/advance {node:"#frich14",zone:"rich"}
execute if score #frich14 mt.ore matches -1 in minecraft:overworld positioned 89 78 26 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #frich14 mt.ore 0
execute if score #frich14 mt.ore matches -1 if score #frich14 mt.ore.idle matches ..1799 run scoreboard players add #frich14 mt.ore.idle 1
execute if score #frich14 mt.ore matches -1 if score #frich14 mt.ore.idle matches 1800.. in minecraft:overworld positioned 89 78 26 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #frich14 mt.ore run function mtgame:ore/choose/rich
execute if score #frich14 mt.ore matches -5..-2 in minecraft:overworld positioned 89 78 26 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#frich14"}
execute if score #frich15 mt.ore matches 0.. run function mtgame:ore/advance {node:"#frich15",zone:"rich"}
execute if score #frich15 mt.ore matches -1 in minecraft:overworld positioned 86 79 71 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #frich15 mt.ore 0
execute if score #frich15 mt.ore matches -1 if score #frich15 mt.ore.idle matches ..1799 run scoreboard players add #frich15 mt.ore.idle 1
execute if score #frich15 mt.ore matches -1 if score #frich15 mt.ore.idle matches 1800.. in minecraft:overworld positioned 86 79 71 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #frich15 mt.ore run function mtgame:ore/choose/rich
execute if score #frich15 mt.ore matches -5..-2 in minecraft:overworld positioned 86 79 71 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#frich15"}
execute if score #frich16 mt.ore matches 0.. run function mtgame:ore/advance {node:"#frich16",zone:"rich"}
execute if score #frich16 mt.ore matches -1 in minecraft:overworld positioned 92 77 76 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #frich16 mt.ore 0
execute if score #frich16 mt.ore matches -1 if score #frich16 mt.ore.idle matches ..1799 run scoreboard players add #frich16 mt.ore.idle 1
execute if score #frich16 mt.ore matches -1 if score #frich16 mt.ore.idle matches 1800.. in minecraft:overworld positioned 92 77 76 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #frich16 mt.ore run function mtgame:ore/choose/rich
execute if score #frich16 mt.ore matches -5..-2 in minecraft:overworld positioned 92 77 76 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#frich16"}
execute if score #frich17 mt.ore matches 0.. run function mtgame:ore/advance {node:"#frich17",zone:"rich"}
execute if score #frich17 mt.ore matches -1 in minecraft:overworld positioned 90 79 86 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #frich17 mt.ore 0
execute if score #frich17 mt.ore matches -1 if score #frich17 mt.ore.idle matches ..1799 run scoreboard players add #frich17 mt.ore.idle 1
execute if score #frich17 mt.ore matches -1 if score #frich17 mt.ore.idle matches 1800.. in minecraft:overworld positioned 90 79 86 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #frich17 mt.ore run function mtgame:ore/choose/rich
execute if score #frich17 mt.ore matches -5..-2 in minecraft:overworld positioned 90 79 86 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#frich17"}
execute if score #frich18 mt.ore matches 0.. run function mtgame:ore/advance {node:"#frich18",zone:"rich"}
execute if score #frich18 mt.ore matches -1 in minecraft:overworld positioned 85 77 90 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #frich18 mt.ore 0
execute if score #frich18 mt.ore matches -1 if score #frich18 mt.ore.idle matches ..1799 run scoreboard players add #frich18 mt.ore.idle 1
execute if score #frich18 mt.ore matches -1 if score #frich18 mt.ore.idle matches 1800.. in minecraft:overworld positioned 85 77 90 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #frich18 mt.ore run function mtgame:ore/choose/rich
execute if score #frich18 mt.ore matches -5..-2 in minecraft:overworld positioned 85 77 90 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#frich18"}
execute if score #fside1 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside1",zone:"side"}
execute if score #fside1 mt.ore matches -1 in minecraft:overworld positioned 9 78 77 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside1 mt.ore 0
execute if score #fside1 mt.ore matches -1 if score #fside1 mt.ore.idle matches ..1799 run scoreboard players add #fside1 mt.ore.idle 1
execute if score #fside1 mt.ore matches -1 if score #fside1 mt.ore.idle matches 1800.. in minecraft:overworld positioned 9 78 77 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside1 mt.ore run function mtgame:ore/choose/side
execute if score #fside1 mt.ore matches -5..-2 in minecraft:overworld positioned 9 78 77 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside1"}
execute if score #fside2 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside2",zone:"side"}
execute if score #fside2 mt.ore matches -1 in minecraft:overworld positioned 10 79 85 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside2 mt.ore 0
execute if score #fside2 mt.ore matches -1 if score #fside2 mt.ore.idle matches ..1799 run scoreboard players add #fside2 mt.ore.idle 1
execute if score #fside2 mt.ore matches -1 if score #fside2 mt.ore.idle matches 1800.. in minecraft:overworld positioned 10 79 85 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside2 mt.ore run function mtgame:ore/choose/side
execute if score #fside2 mt.ore matches -5..-2 in minecraft:overworld positioned 10 79 85 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside2"}
execute if score #fside3 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside3",zone:"side"}
execute if score #fside3 mt.ore matches -1 in minecraft:overworld positioned 16 78 89 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside3 mt.ore 0
execute if score #fside3 mt.ore matches -1 if score #fside3 mt.ore.idle matches ..1799 run scoreboard players add #fside3 mt.ore.idle 1
execute if score #fside3 mt.ore matches -1 if score #fside3 mt.ore.idle matches 1800.. in minecraft:overworld positioned 16 78 89 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside3 mt.ore run function mtgame:ore/choose/side
execute if score #fside3 mt.ore matches -5..-2 in minecraft:overworld positioned 16 78 89 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside3"}
execute if score #fside4 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside4",zone:"side"}
execute if score #fside4 mt.ore matches -1 in minecraft:overworld positioned 18 79 72 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside4 mt.ore 0
execute if score #fside4 mt.ore matches -1 if score #fside4 mt.ore.idle matches ..1799 run scoreboard players add #fside4 mt.ore.idle 1
execute if score #fside4 mt.ore matches -1 if score #fside4 mt.ore.idle matches 1800.. in minecraft:overworld positioned 18 79 72 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside4 mt.ore run function mtgame:ore/choose/side
execute if score #fside4 mt.ore matches -5..-2 in minecraft:overworld positioned 18 79 72 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside4"}
execute if score #fside5 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside5",zone:"side"}
execute if score #fside5 mt.ore matches -1 in minecraft:overworld positioned 31 77 86 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside5 mt.ore 0
execute if score #fside5 mt.ore matches -1 if score #fside5 mt.ore.idle matches ..1799 run scoreboard players add #fside5 mt.ore.idle 1
execute if score #fside5 mt.ore matches -1 if score #fside5 mt.ore.idle matches 1800.. in minecraft:overworld positioned 31 77 86 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside5 mt.ore run function mtgame:ore/choose/side
execute if score #fside5 mt.ore matches -5..-2 in minecraft:overworld positioned 31 77 86 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside5"}
execute if score #fside6 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside6",zone:"side"}
execute if score #fside6 mt.ore matches -1 in minecraft:overworld positioned 49 79 74 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside6 mt.ore 0
execute if score #fside6 mt.ore matches -1 if score #fside6 mt.ore.idle matches ..1799 run scoreboard players add #fside6 mt.ore.idle 1
execute if score #fside6 mt.ore matches -1 if score #fside6 mt.ore.idle matches 1800.. in minecraft:overworld positioned 49 79 74 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside6 mt.ore run function mtgame:ore/choose/side
execute if score #fside6 mt.ore matches -5..-2 in minecraft:overworld positioned 49 79 74 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside6"}
execute if score #fside7 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside7",zone:"side"}
execute if score #fside7 mt.ore matches -1 in minecraft:overworld positioned 62 79 85 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside7 mt.ore 0
execute if score #fside7 mt.ore matches -1 if score #fside7 mt.ore.idle matches ..1799 run scoreboard players add #fside7 mt.ore.idle 1
execute if score #fside7 mt.ore matches -1 if score #fside7 mt.ore.idle matches 1800.. in minecraft:overworld positioned 62 79 85 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside7 mt.ore run function mtgame:ore/choose/side
execute if score #fside7 mt.ore matches -5..-2 in minecraft:overworld positioned 62 79 85 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside7"}
execute if score #fside8 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside8",zone:"side"}
execute if score #fside8 mt.ore matches -1 in minecraft:overworld positioned 38 78 62 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside8 mt.ore 0
execute if score #fside8 mt.ore matches -1 if score #fside8 mt.ore.idle matches ..1799 run scoreboard players add #fside8 mt.ore.idle 1
execute if score #fside8 mt.ore matches -1 if score #fside8 mt.ore.idle matches 1800.. in minecraft:overworld positioned 38 78 62 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside8 mt.ore run function mtgame:ore/choose/side
execute if score #fside8 mt.ore matches -5..-2 in minecraft:overworld positioned 38 78 62 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside8"}
execute if score #fside9 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside9",zone:"side"}
execute if score #fside9 mt.ore matches -1 in minecraft:overworld positioned 45 79 36 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside9 mt.ore 0
execute if score #fside9 mt.ore matches -1 if score #fside9 mt.ore.idle matches ..1799 run scoreboard players add #fside9 mt.ore.idle 1
execute if score #fside9 mt.ore matches -1 if score #fside9 mt.ore.idle matches 1800.. in minecraft:overworld positioned 45 79 36 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside9 mt.ore run function mtgame:ore/choose/side
execute if score #fside9 mt.ore matches -5..-2 in minecraft:overworld positioned 45 79 36 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside9"}
execute if score #fside10 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside10",zone:"side"}
execute if score #fside10 mt.ore matches -1 in minecraft:overworld positioned 51 77 26 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside10 mt.ore 0
execute if score #fside10 mt.ore matches -1 if score #fside10 mt.ore.idle matches ..1799 run scoreboard players add #fside10 mt.ore.idle 1
execute if score #fside10 mt.ore matches -1 if score #fside10 mt.ore.idle matches 1800.. in minecraft:overworld positioned 51 77 26 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside10 mt.ore run function mtgame:ore/choose/side
execute if score #fside10 mt.ore matches -5..-2 in minecraft:overworld positioned 51 77 26 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside10"}
execute if score #fside11 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside11",zone:"side"}
execute if score #fside11 mt.ore matches -1 in minecraft:overworld positioned 68 78 50 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside11 mt.ore 0
execute if score #fside11 mt.ore matches -1 if score #fside11 mt.ore.idle matches ..1799 run scoreboard players add #fside11 mt.ore.idle 1
execute if score #fside11 mt.ore matches -1 if score #fside11 mt.ore.idle matches 1800.. in minecraft:overworld positioned 68 78 50 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside11 mt.ore run function mtgame:ore/choose/side
execute if score #fside11 mt.ore matches -5..-2 in minecraft:overworld positioned 68 78 50 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside11"}
execute if score #fside12 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside12",zone:"side"}
execute if score #fside12 mt.ore matches -1 in minecraft:overworld positioned 19 79 129 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside12 mt.ore 0
execute if score #fside12 mt.ore matches -1 if score #fside12 mt.ore.idle matches ..1799 run scoreboard players add #fside12 mt.ore.idle 1
execute if score #fside12 mt.ore matches -1 if score #fside12 mt.ore.idle matches 1800.. in minecraft:overworld positioned 19 79 129 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside12 mt.ore run function mtgame:ore/choose/side
execute if score #fside12 mt.ore matches -5..-2 in minecraft:overworld positioned 19 79 129 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside12"}
execute if score #fside13 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside13",zone:"side"}
execute if score #fside13 mt.ore matches -1 in minecraft:overworld positioned 36 78 117 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside13 mt.ore 0
execute if score #fside13 mt.ore matches -1 if score #fside13 mt.ore.idle matches ..1799 run scoreboard players add #fside13 mt.ore.idle 1
execute if score #fside13 mt.ore matches -1 if score #fside13 mt.ore.idle matches 1800.. in minecraft:overworld positioned 36 78 117 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside13 mt.ore run function mtgame:ore/choose/side
execute if score #fside13 mt.ore matches -5..-2 in minecraft:overworld positioned 36 78 117 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside13"}
execute if score #fside14 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside14",zone:"side"}
execute if score #fside14 mt.ore matches -1 in minecraft:overworld positioned 39 79 96 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside14 mt.ore 0
execute if score #fside14 mt.ore matches -1 if score #fside14 mt.ore.idle matches ..1799 run scoreboard players add #fside14 mt.ore.idle 1
execute if score #fside14 mt.ore matches -1 if score #fside14 mt.ore.idle matches 1800.. in minecraft:overworld positioned 39 79 96 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside14 mt.ore run function mtgame:ore/choose/side
execute if score #fside14 mt.ore matches -5..-2 in minecraft:overworld positioned 39 79 96 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside14"}
execute if score #fside15 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside15",zone:"side"}
execute if score #fside15 mt.ore matches -1 in minecraft:overworld positioned 54 77 96 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside15 mt.ore 0
execute if score #fside15 mt.ore matches -1 if score #fside15 mt.ore.idle matches ..1799 run scoreboard players add #fside15 mt.ore.idle 1
execute if score #fside15 mt.ore matches -1 if score #fside15 mt.ore.idle matches 1800.. in minecraft:overworld positioned 54 77 96 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside15 mt.ore run function mtgame:ore/choose/side
execute if score #fside15 mt.ore matches -5..-2 in minecraft:overworld positioned 54 77 96 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside15"}
execute if score #fside16 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside16",zone:"side"}
execute if score #fside16 mt.ore matches -1 in minecraft:overworld positioned 42 78 89 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside16 mt.ore 0
execute if score #fside16 mt.ore matches -1 if score #fside16 mt.ore.idle matches ..1799 run scoreboard players add #fside16 mt.ore.idle 1
execute if score #fside16 mt.ore matches -1 if score #fside16 mt.ore.idle matches 1800.. in minecraft:overworld positioned 42 78 89 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside16 mt.ore run function mtgame:ore/choose/side
execute if score #fside16 mt.ore matches -5..-2 in minecraft:overworld positioned 42 78 89 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside16"}
execute if score #fside17 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside17",zone:"side"}
execute if score #fside17 mt.ore matches -1 in minecraft:overworld positioned 70 79 108 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside17 mt.ore 0
execute if score #fside17 mt.ore matches -1 if score #fside17 mt.ore.idle matches ..1799 run scoreboard players add #fside17 mt.ore.idle 1
execute if score #fside17 mt.ore matches -1 if score #fside17 mt.ore.idle matches 1800.. in minecraft:overworld positioned 70 79 108 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside17 mt.ore run function mtgame:ore/choose/side
execute if score #fside17 mt.ore matches -5..-2 in minecraft:overworld positioned 70 79 108 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside17"}
execute if score #fside18 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside18",zone:"side"}
execute if score #fside18 mt.ore matches -1 in minecraft:overworld positioned 83 78 60 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside18 mt.ore 0
execute if score #fside18 mt.ore matches -1 if score #fside18 mt.ore.idle matches ..1799 run scoreboard players add #fside18 mt.ore.idle 1
execute if score #fside18 mt.ore matches -1 if score #fside18 mt.ore.idle matches 1800.. in minecraft:overworld positioned 83 78 60 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside18 mt.ore run function mtgame:ore/choose/side
execute if score #fside18 mt.ore matches -5..-2 in minecraft:overworld positioned 83 78 60 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside18"}
execute if score #fside19 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside19",zone:"side"}
execute if score #fside19 mt.ore matches -1 in minecraft:overworld positioned 149 79 75 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside19 mt.ore 0
execute if score #fside19 mt.ore matches -1 if score #fside19 mt.ore.idle matches ..1799 run scoreboard players add #fside19 mt.ore.idle 1
execute if score #fside19 mt.ore matches -1 if score #fside19 mt.ore.idle matches 1800.. in minecraft:overworld positioned 149 79 75 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside19 mt.ore run function mtgame:ore/choose/side
execute if score #fside19 mt.ore matches -5..-2 in minecraft:overworld positioned 149 79 75 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside19"}
execute if score #fside20 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside20",zone:"side"}
execute if score #fside20 mt.ore matches -1 in minecraft:overworld positioned 151 77 83 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside20 mt.ore 0
execute if score #fside20 mt.ore matches -1 if score #fside20 mt.ore.idle matches ..1799 run scoreboard players add #fside20 mt.ore.idle 1
execute if score #fside20 mt.ore matches -1 if score #fside20 mt.ore.idle matches 1800.. in minecraft:overworld positioned 151 77 83 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside20 mt.ore run function mtgame:ore/choose/side
execute if score #fside20 mt.ore matches -5..-2 in minecraft:overworld positioned 151 77 83 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside20"}
execute if score #fside21 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside21",zone:"side"}
execute if score #fside21 mt.ore matches -1 in minecraft:overworld positioned 144 77 88 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside21 mt.ore 0
execute if score #fside21 mt.ore matches -1 if score #fside21 mt.ore.idle matches ..1799 run scoreboard players add #fside21 mt.ore.idle 1
execute if score #fside21 mt.ore matches -1 if score #fside21 mt.ore.idle matches 1800.. in minecraft:overworld positioned 144 77 88 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside21 mt.ore run function mtgame:ore/choose/side
execute if score #fside21 mt.ore matches -5..-2 in minecraft:overworld positioned 144 77 88 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside21"}
execute if score #fside22 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside22",zone:"side"}
execute if score #fside22 mt.ore matches -1 in minecraft:overworld positioned 140 77 73 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside22 mt.ore 0
execute if score #fside22 mt.ore matches -1 if score #fside22 mt.ore.idle matches ..1799 run scoreboard players add #fside22 mt.ore.idle 1
execute if score #fside22 mt.ore matches -1 if score #fside22 mt.ore.idle matches 1800.. in minecraft:overworld positioned 140 77 73 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside22 mt.ore run function mtgame:ore/choose/side
execute if score #fside22 mt.ore matches -5..-2 in minecraft:overworld positioned 140 77 73 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside22"}
execute if score #fside23 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside23",zone:"side"}
execute if score #fside23 mt.ore matches -1 in minecraft:overworld positioned 129 78 86 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside23 mt.ore 0
execute if score #fside23 mt.ore matches -1 if score #fside23 mt.ore.idle matches ..1799 run scoreboard players add #fside23 mt.ore.idle 1
execute if score #fside23 mt.ore matches -1 if score #fside23 mt.ore.idle matches 1800.. in minecraft:overworld positioned 129 78 86 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside23 mt.ore run function mtgame:ore/choose/side
execute if score #fside23 mt.ore matches -5..-2 in minecraft:overworld positioned 129 78 86 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside23"}
execute if score #fside24 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside24",zone:"side"}
execute if score #fside24 mt.ore matches -1 in minecraft:overworld positioned 111 79 74 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside24 mt.ore 0
execute if score #fside24 mt.ore matches -1 if score #fside24 mt.ore.idle matches ..1799 run scoreboard players add #fside24 mt.ore.idle 1
execute if score #fside24 mt.ore matches -1 if score #fside24 mt.ore.idle matches 1800.. in minecraft:overworld positioned 111 79 74 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside24 mt.ore run function mtgame:ore/choose/side
execute if score #fside24 mt.ore matches -5..-2 in minecraft:overworld positioned 111 79 74 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside24"}
execute if score #fside25 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside25",zone:"side"}
execute if score #fside25 mt.ore matches -1 in minecraft:overworld positioned 97 77 85 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside25 mt.ore 0
execute if score #fside25 mt.ore matches -1 if score #fside25 mt.ore.idle matches ..1799 run scoreboard players add #fside25 mt.ore.idle 1
execute if score #fside25 mt.ore matches -1 if score #fside25 mt.ore.idle matches 1800.. in minecraft:overworld positioned 97 77 85 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside25 mt.ore run function mtgame:ore/choose/side
execute if score #fside25 mt.ore matches -5..-2 in minecraft:overworld positioned 97 77 85 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside25"}
execute if score #fside26 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside26",zone:"side"}
execute if score #fside26 mt.ore matches -1 in minecraft:overworld positioned 122 78 62 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside26 mt.ore 0
execute if score #fside26 mt.ore matches -1 if score #fside26 mt.ore.idle matches ..1799 run scoreboard players add #fside26 mt.ore.idle 1
execute if score #fside26 mt.ore matches -1 if score #fside26 mt.ore.idle matches 1800.. in minecraft:overworld positioned 122 78 62 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside26 mt.ore run function mtgame:ore/choose/side
execute if score #fside26 mt.ore matches -5..-2 in minecraft:overworld positioned 122 78 62 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside26"}
execute if score #fside27 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside27",zone:"side"}
execute if score #fside27 mt.ore matches -1 in minecraft:overworld positioned 115 79 36 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside27 mt.ore 0
execute if score #fside27 mt.ore matches -1 if score #fside27 mt.ore.idle matches ..1799 run scoreboard players add #fside27 mt.ore.idle 1
execute if score #fside27 mt.ore matches -1 if score #fside27 mt.ore.idle matches 1800.. in minecraft:overworld positioned 115 79 36 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside27 mt.ore run function mtgame:ore/choose/side
execute if score #fside27 mt.ore matches -5..-2 in minecraft:overworld positioned 115 79 36 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside27"}
execute if score #fside28 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside28",zone:"side"}
execute if score #fside28 mt.ore matches -1 in minecraft:overworld positioned 109 78 26 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside28 mt.ore 0
execute if score #fside28 mt.ore matches -1 if score #fside28 mt.ore.idle matches ..1799 run scoreboard players add #fside28 mt.ore.idle 1
execute if score #fside28 mt.ore matches -1 if score #fside28 mt.ore.idle matches 1800.. in minecraft:overworld positioned 109 78 26 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside28 mt.ore run function mtgame:ore/choose/side
execute if score #fside28 mt.ore matches -5..-2 in minecraft:overworld positioned 109 78 26 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside28"}
execute if score #fside29 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside29",zone:"side"}
execute if score #fside29 mt.ore matches -1 in minecraft:overworld positioned 92 78 50 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside29 mt.ore 0
execute if score #fside29 mt.ore matches -1 if score #fside29 mt.ore.idle matches ..1799 run scoreboard players add #fside29 mt.ore.idle 1
execute if score #fside29 mt.ore matches -1 if score #fside29 mt.ore.idle matches 1800.. in minecraft:overworld positioned 92 78 50 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside29 mt.ore run function mtgame:ore/choose/side
execute if score #fside29 mt.ore matches -5..-2 in minecraft:overworld positioned 92 78 50 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside29"}
execute if score #fside30 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside30",zone:"side"}
execute if score #fside30 mt.ore matches -1 in minecraft:overworld positioned 135 77 129 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside30 mt.ore 0
execute if score #fside30 mt.ore matches -1 if score #fside30 mt.ore.idle matches ..1799 run scoreboard players add #fside30 mt.ore.idle 1
execute if score #fside30 mt.ore matches -1 if score #fside30 mt.ore.idle matches 1800.. in minecraft:overworld positioned 135 77 129 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside30 mt.ore run function mtgame:ore/choose/side
execute if score #fside30 mt.ore matches -5..-2 in minecraft:overworld positioned 135 77 129 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside30"}
execute if score #fside31 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside31",zone:"side"}
execute if score #fside31 mt.ore matches -1 in minecraft:overworld positioned 124 78 118 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside31 mt.ore 0
execute if score #fside31 mt.ore matches -1 if score #fside31 mt.ore.idle matches ..1799 run scoreboard players add #fside31 mt.ore.idle 1
execute if score #fside31 mt.ore matches -1 if score #fside31 mt.ore.idle matches 1800.. in minecraft:overworld positioned 124 78 118 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside31 mt.ore run function mtgame:ore/choose/side
execute if score #fside31 mt.ore matches -5..-2 in minecraft:overworld positioned 124 78 118 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside31"}
execute if score #fside32 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside32",zone:"side"}
execute if score #fside32 mt.ore matches -1 in minecraft:overworld positioned 121 79 96 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside32 mt.ore 0
execute if score #fside32 mt.ore matches -1 if score #fside32 mt.ore.idle matches ..1799 run scoreboard players add #fside32 mt.ore.idle 1
execute if score #fside32 mt.ore matches -1 if score #fside32 mt.ore.idle matches 1800.. in minecraft:overworld positioned 121 79 96 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside32 mt.ore run function mtgame:ore/choose/side
execute if score #fside32 mt.ore matches -5..-2 in minecraft:overworld positioned 121 79 96 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside32"}
execute if score #fside33 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside33",zone:"side"}
execute if score #fside33 mt.ore matches -1 in minecraft:overworld positioned 104 78 98 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside33 mt.ore 0
execute if score #fside33 mt.ore matches -1 if score #fside33 mt.ore.idle matches ..1799 run scoreboard players add #fside33 mt.ore.idle 1
execute if score #fside33 mt.ore matches -1 if score #fside33 mt.ore.idle matches 1800.. in minecraft:overworld positioned 104 78 98 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside33 mt.ore run function mtgame:ore/choose/side
execute if score #fside33 mt.ore matches -5..-2 in minecraft:overworld positioned 104 78 98 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside33"}
execute if score #fside34 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside34",zone:"side"}
execute if score #fside34 mt.ore matches -1 in minecraft:overworld positioned 118 79 90 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside34 mt.ore 0
execute if score #fside34 mt.ore matches -1 if score #fside34 mt.ore.idle matches ..1799 run scoreboard players add #fside34 mt.ore.idle 1
execute if score #fside34 mt.ore matches -1 if score #fside34 mt.ore.idle matches 1800.. in minecraft:overworld positioned 118 79 90 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside34 mt.ore run function mtgame:ore/choose/side
execute if score #fside34 mt.ore matches -5..-2 in minecraft:overworld positioned 118 79 90 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside34"}
execute if score #fside35 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside35",zone:"side"}
execute if score #fside35 mt.ore matches -1 in minecraft:overworld positioned 83 77 110 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside35 mt.ore 0
execute if score #fside35 mt.ore matches -1 if score #fside35 mt.ore.idle matches ..1799 run scoreboard players add #fside35 mt.ore.idle 1
execute if score #fside35 mt.ore matches -1 if score #fside35 mt.ore.idle matches 1800.. in minecraft:overworld positioned 83 77 110 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside35 mt.ore run function mtgame:ore/choose/side
execute if score #fside35 mt.ore matches -5..-2 in minecraft:overworld positioned 83 77 110 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside35"}
execute if score #fside36 mt.ore matches 0.. run function mtgame:ore/advance {node:"#fside36",zone:"side"}
execute if score #fside36 mt.ore matches -1 in minecraft:overworld positioned 75 78 38 if loaded ~ ~ ~ if block ~ ~ ~ minecraft:air run scoreboard players set #fside36 mt.ore 0
execute if score #fside36 mt.ore matches -1 if score #fside36 mt.ore.idle matches ..1799 run scoreboard players add #fside36 mt.ore.idle 1
execute if score #fside36 mt.ore matches -1 if score #fside36 mt.ore.idle matches 1800.. in minecraft:overworld positioned 75 78 38 if loaded ~ ~ ~ if block ~ ~ ~ #mtgame:mineable store result score #fside36 mt.ore run function mtgame:ore/choose/side
execute if score #fside36 mt.ore matches -5..-2 in minecraft:overworld positioned 75 78 38 if loaded ~ ~ ~ run function mtgame:ore/place {node:"#fside36"}
