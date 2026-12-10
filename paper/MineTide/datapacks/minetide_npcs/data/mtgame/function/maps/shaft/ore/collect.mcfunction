execute if score #phase mtg.match matches 1 as @a[tag=mtg.play,tag=mtg.kitted] if items entity @s weapon.mainhand #minecraft:pickaxes[minecraft:can_break={predicates:[{blocks:"#mtgame:mineable"}]},!minecraft:enchantments~[{enchantments:"mtgame:mine_ore"}]] run item modify entity @s weapon.mainhand {function:"minecraft:set_enchantments",enchantments:{"mtgame:mine_ore":1}}
execute as @e[type=minecraft:item,x=28,dx=71,y=76,dy=15,z=44,dz=63,nbt={Item:{components:{"minecraft:custom_data":{mtg_ore:{}}}}}] run function mtgame:ore/deliver
function mtguard:heartbeat
