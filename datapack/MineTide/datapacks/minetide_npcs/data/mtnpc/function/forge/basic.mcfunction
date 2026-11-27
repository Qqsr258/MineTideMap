execute if items entity @s weapon.mainhand minecraft:mace run return run function mtnpc:forge/mace_leap
execute if items entity @s weapon.mainhand #mtnpc:to_iron run return run function mtnpc:forge/to_iron
execute if items entity @s weapon.mainhand #mtnpc:to_diamond run return run function mtnpc:forge/to_diamond
tellraw @s {"translate":"minetide.text.0951cc782ec2","fallback":"可将皮革护甲、石质武器或工具升为铁质，或将同类铁质装备升为钻石。潜行右键可附魔。","color":"gold","italic":false}
