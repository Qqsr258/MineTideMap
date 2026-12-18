execute unless score #phase mtg.match matches 1 run return 0
scoreboard players add #cycle mt.cryo 1
execute if score #cycle mt.cryo matches 800.. run scoreboard players set #cycle mt.cryo 0
scoreboard players operation #m10 mt.cryo = #cycle mt.cryo
scoreboard players operation #m10 mt.cryo %= #ten mt.cryo
execute if score #m10 mt.cryo matches 0 run function mtgame:maps/cryolab/hazard/maglev_boost
execute if score #cycle mt.cryo matches 680 run tellraw @a[tag=mtg.play] {"text":"[极地钻探警报] 冷凝阀即将泄压！6秒后中央钻探井将弥漫低温寒雾！","color":"aqua"}
execute if score #cycle mt.cryo matches 680 in minecraft:overworld positioned 64.0 72 64.0 run playsound minecraft:block.beacon.ambient ambient @a[distance=..80] ~ ~ ~ 0.9 1.4
execute if score #cycle mt.cryo matches 0 run tellraw @a[tag=mtg.play] {"text":"[液氮寒潮] 钻探井寒雾弥漫！借助弯折蓝冰滑轨或外环巷道转移！","color":"blue","bold":true}
execute if score #cycle mt.cryo matches 0..139 run scoreboard players operation #m20 mt.cryo = #cycle mt.cryo
execute if score #cycle mt.cryo matches 0..139 run scoreboard players operation #m20 mt.cryo %= #twenty mt.cryo
execute if score #cycle mt.cryo matches 0..139 if score #m20 mt.cryo matches 0 run function mtgame:maps/cryolab/hazard/cryo_mist_pulse
execute if score #cycle mt.cryo matches 140 run function mtgame:maps/cryolab/hazard/cryo_surge
