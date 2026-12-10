execute unless items entity @s weapon.mainhand minecraft:echo_shard[minecraft:custom_data~{mtgate:"switchyard_pull"}] run return 0
execute unless function mtroller:open run return 0
function mtgate:tool/spend
return 1
