execute if entity @s[tag=mtn.localizing] run return 0
tag @s add mtn.localizing
clear @s minecraft:armadillo_scute[minecraft:custom_data~{mt_reflect:1b}]
execute if items entity @s container.* minecraft:carrot_on_a_stick[minecraft:custom_data~{mt_recall:1b},minecraft:lore=["{\"translate\":\"minetide.text.227224c171bd\",\"fallback\":\"右键使用，原地停留 3 秒后返回己方出生点。\",\"italic\":false,\"color\":\"gray\"}"]] run function mtnpc:localize/recall
execute if items entity @s weapon.offhand minecraft:carrot_on_a_stick[minecraft:custom_data~{mt_recall:1b},minecraft:lore=["{\"translate\":\"minetide.text.227224c171bd\",\"fallback\":\"右键使用，原地停留 3 秒后返回己方出生点。\",\"italic\":false,\"color\":\"gray\"}"]] run function mtnpc:localize/recall
execute if items entity @s container.* minecraft:echo_shard[minecraft:custom_data~{mtgate:"switchyard_pull"},minecraft:max_stack_size=1] run function mtnpc:localize/lever
execute if items entity @s weapon.offhand minecraft:echo_shard[minecraft:custom_data~{mtgate:"switchyard_pull"},minecraft:max_stack_size=1] run function mtnpc:localize/lever
execute if items entity @s container.* minecraft:stick[minecraft:custom_data~{PublicBukkitValues:{"minetidespeedstick:speed_stick":1b}},minecraft:custom_name='{"text":"速度击退棒"}'] run function mtnpc:localize/stick
execute if items entity @s weapon.offhand minecraft:stick[minecraft:custom_data~{PublicBukkitValues:{"minetidespeedstick:speed_stick":1b}},minecraft:custom_name='{"text":"速度击退棒"}'] run function mtnpc:localize/stick
execute if items entity @s container.* minecraft:stick[minecraft:custom_data~{PublicBukkitValues:{"minetidespeedstick:speed_stick":1b}},minecraft:custom_name='{"text":"","extra":["速度击退棒"]}'] run function mtnpc:localize/paper_stick
execute if items entity @s weapon.offhand minecraft:stick[minecraft:custom_data~{PublicBukkitValues:{"minetidespeedstick:speed_stick":1b}},minecraft:custom_name='{"text":"","extra":["速度击退棒"]}'] run function mtnpc:localize/paper_stick
tag @s add mtn.items_v4
tag @s remove mtn.localizing
advancement revoke @s only mtnpc:localize/items
