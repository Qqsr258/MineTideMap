execute unless entity @s[tag=mtg.kitted] run return 0
tag @s remove mtg.inventory_checked
advancement revoke @s only mtgame:equipment_change
