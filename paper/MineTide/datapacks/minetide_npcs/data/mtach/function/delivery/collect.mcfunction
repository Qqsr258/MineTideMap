data modify storage mtach:delivery pending set value []
data modify storage mtach:delivery pending append from entity @s Inventory[{id:"minecraft:emerald",components:{"minecraft:custom_data":{mtach_delivery:{pending:1b}}}}]
execute if data storage mtach:delivery pending[0] run function mtach:delivery/next
