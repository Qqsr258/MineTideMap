attribute @s minecraft:max_health base set 21
attribute @s minecraft:attack_damage base set 4.5
data merge entity @s {HandItems:[{"id":"minecraft:iron_sword","count":1,"components":{"minecraft:unbreakable":{},"minecraft:attribute_modifiers":{"modifiers":[{"id":"minetide:wave_sword","type":"minecraft:attack_damage","amount":3,"operation":"add_value","slot":"mainhand"}]}}},{}],ArmorItems:[{},{},{"id":"minecraft:iron_chestplate","count":1,"components":{"minecraft:unbreakable":{}}},{"id":"minecraft:iron_helmet","count":1,"components":{"minecraft:unbreakable":{}}}]}
