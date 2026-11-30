execute if items entity @s weapon.mainhand minecraft:mace[minecraft:custom_data~{mt_mace_leap:1b}] run return run tellraw @s {"translate":"minetide.text.7761eb6bc92f","fallback":"这把重锤已升级。右键获得 2 秒跳跃提升 II，冷却 30 秒。","color":"gold","italic":false}
scoreboard players set #kind mtn.sys 17
function mtnpc:forge/order
