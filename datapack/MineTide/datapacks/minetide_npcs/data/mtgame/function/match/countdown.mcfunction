function mtgame:match/roster
execute if score #practice mtg.match matches 1 unless score #total mtg.match matches 1 run return run function mtgame:match/abort_start
execute if score #practice mtg.match matches 0 unless score #north mtg.match matches 1..4 run return run function mtgame:match/abort_start
execute if score #practice mtg.match matches 0 unless score #east mtg.match matches 1..4 run return run function mtgame:match/abort_start
execute as @a[tag=mtg.member,tag=mtg.play] unless entity @s[tag=mtg.preparing] run function mtgame:vitals/prime
execute as @a[tag=mtg.member,tag=mtg.play] unless entity @s[nbt={foodLevel:20,foodSaturationLevel:0.0f}] run function mtgame:vitals/prepare
execute as @a[tag=mtg.member,tag=mtg.play] if entity @s[nbt={foodLevel:20,foodSaturationLevel:0.0f}] run effect clear @s minecraft:hunger
execute if score #countdown mtg.match matches 100 run title @a[tag=mtg.member] subtitle {"translate":"minetide.text.fa19e85259e3","fallback":"正在准备矿井","color":"aqua"}
execute if score #countdown mtg.match matches 100 run title @a[tag=mtg.member] title {"text": "5", "color": "gold", "bold": true}
execute if score #countdown mtg.match matches 80 run title @a[tag=mtg.member] subtitle {"translate":"minetide.text.fa19e85259e3","fallback":"正在准备矿井","color":"aqua"}
execute if score #countdown mtg.match matches 80 run title @a[tag=mtg.member] title {"text": "4", "color": "gold", "bold": true}
execute if score #countdown mtg.match matches 60 run title @a[tag=mtg.member] subtitle {"translate":"minetide.text.fa19e85259e3","fallback":"正在准备矿井","color":"aqua"}
execute if score #countdown mtg.match matches 60 run title @a[tag=mtg.member] title {"text": "3", "color": "gold", "bold": true}
execute if score #countdown mtg.match matches 40 run title @a[tag=mtg.member] subtitle {"translate":"minetide.text.fa19e85259e3","fallback":"正在准备矿井","color":"aqua"}
execute if score #countdown mtg.match matches 40 run title @a[tag=mtg.member] title {"text": "2", "color": "gold", "bold": true}
execute if score #countdown mtg.match matches 20 run title @a[tag=mtg.member] subtitle {"translate":"minetide.text.fa19e85259e3","fallback":"正在准备矿井","color":"aqua"}
execute if score #countdown mtg.match matches 20 run title @a[tag=mtg.member] title {"text": "1", "color": "gold", "bold": true}
execute if score #countdown mtg.match matches 1 run title @a[tag=mtg.member] times 0 100000 0
execute if score #countdown mtg.match matches 1 run title @a[tag=mtg.member] subtitle {"text":""}
execute if score #countdown mtg.match matches 1 run title @a[tag=mtg.member] title {"translate":"minetide.text.fa19e85259e3","fallback":"正在准备矿井","color":"aqua"}
execute if score #countdown mtg.match matches 1.. run scoreboard players remove #countdown mtg.match 1
