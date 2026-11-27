execute if items entity @s weapon.mainhand minecraft:mace[minecraft:custom_data~{mt_mace_leap:1b}] run return run tellraw @s {"translate":"minetide.text.1524a89c7549","fallback":"这把重锤已升级，主手持握时获得跳跃提升 III。","color":"gold","italic":false}
scoreboard players set #kind mtn.sys 17
function mtnpc:forge/order
