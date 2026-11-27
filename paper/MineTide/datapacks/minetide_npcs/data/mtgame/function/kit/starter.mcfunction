scoreboard players set @s mtg.deaths 0
function mtgame:marker/issue
give @s minecraft:stone_sword[minecraft:unbreakable={}]
give @s minecraft:iron_pickaxe[minecraft:unbreakable={},minecraft:custom_data={mtg_starter_pick:1b},minecraft:can_break={predicates:[{blocks:"#mtgame:mineable"}]}]
give @s minecraft:cooked_beef 4
function mtgame:kit/team_coat
item replace entity @s armor.head with minecraft:leather_helmet[minecraft:unbreakable={}]
item replace entity @s armor.legs with minecraft:leather_leggings[minecraft:unbreakable={}]
item replace entity @s armor.feet with minecraft:leather_boots[minecraft:unbreakable={}]
