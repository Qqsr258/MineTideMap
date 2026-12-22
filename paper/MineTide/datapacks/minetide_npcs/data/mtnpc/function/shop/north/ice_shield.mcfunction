execute unless score #north mtn.gold matches 2.. run return run function mtnpc:market/short_gold
execute unless function mtnpc:items/empty unless items entity @s inventory.* minecraft:ice[custom_data~{mtr_shield:1b},!count=64] unless items entity @s hotbar.* minecraft:ice[custom_data~{mtr_shield:1b},!count=64] run return run tellraw @s {"translate":"minetide.text.67619ee46f43","fallback":"背包放不下整份商品，请先腾出空间。","color":"red"}
give @s minecraft:ice[minecraft:custom_data={mtr_shield:1b},minecraft:custom_name='{"translate":"minetide.text.20cbc47627af","fallback":"寒冰护盾","color":"aqua","italic":false}'] 1
scoreboard players remove #north mtn.gold 2
return 1
