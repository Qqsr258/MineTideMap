attribute @s minecraft:max_health base set 15
attribute @s minecraft:attack_damage base set 3.5
data merge entity @s {HandItems:[{"id":"minecraft:stone_sword","count":1,"components":{"minecraft:unbreakable":{},"minecraft:attribute_modifiers":{"modifiers":[{"id":"minetide:wave_sword","type":"minecraft:attack_damage","amount":2,"operation":"add_value","slot":"mainhand"}]}}},{}],ArmorItems:[{},{},{},{}]}
