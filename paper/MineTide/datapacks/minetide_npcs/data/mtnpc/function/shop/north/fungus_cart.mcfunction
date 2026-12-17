execute unless score #north mtn.iron matches 3.. run return run function mtnpc:market/short_iron
execute unless function mtnpc:items/empty unless items entity @s inventory.* minecraft:minecart[custom_data~{mtf_cart:1b},!count=64] unless items entity @s hotbar.* minecraft:minecart[custom_data~{mtf_cart:1b},!count=64] run return run tellraw @s {"translate":"minetide.text.67619ee46f43","fallback":"背包放不下整份商品，请先腾出空间。","color":"red"}
give @s minecraft:minecart[minecraft:custom_data={mtf_cart:1b},minecraft:max_stack_size=64,minecraft:custom_name='{"translate":"minetide.fungus.cart","fallback":"一次性矿车","color":"aqua","italic":false}'] 1
scoreboard players remove #north mtn.iron 3
return 1

