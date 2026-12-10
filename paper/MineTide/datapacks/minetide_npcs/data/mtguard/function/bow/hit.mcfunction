tag @e[tag=mtguard.current,limit=1] add mtguard.hit
execute if entity @e[tag=mtguard.current,tag=mtguard.shot.ne] if score @s mtguard.ne matches 1.. run damage @s 4 mtguard:sentry_arrow by @e[tag=mtguard.current,limit=1] from @e[tag=mtguard.shooter,limit=1]
execute if entity @e[tag=mtguard.current,tag=mtguard.shot.sw] if score @s mtguard.sw matches 1.. run damage @s 4 mtguard:sentry_arrow by @e[tag=mtguard.current,limit=1] from @e[tag=mtguard.shooter,limit=1]
