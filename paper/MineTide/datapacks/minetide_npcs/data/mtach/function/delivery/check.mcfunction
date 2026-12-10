$execute store result score #delivery_after mtn.sys run clear @s minecraft:emerald[!minecraft:custom_name,minecraft:custom_data~{mtach_delivery:{owner:$(owner),round:$(round),team:"$(team)"}}] 0
execute if score #delivery_after mtn.sys < #delivery_before mtn.sys run advancement grant @s only mtach:special_delivery
