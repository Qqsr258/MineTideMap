execute unless dimension minecraft:overworld run return 0
execute if items entity @s weapon.mainhand minecraft:echo_shard[minecraft:custom_data~{mtgate:"switchyard_pull"},count=1] run return run item replace entity @s weapon.mainhand with minecraft:air
execute if items entity @s weapon.mainhand minecraft:echo_shard[minecraft:custom_data~{mtgate:"switchyard_pull"}] run return run item modify entity @s weapon.mainhand mtgate:spend_lever
return 0
