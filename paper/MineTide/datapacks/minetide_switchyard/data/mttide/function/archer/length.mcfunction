scoreboard players set #bow_len mt.vec 1
execute if score #bow_sq mt.vec matches 2.. run scoreboard players set #bow_len mt.vec 2
execute if score #bow_sq mt.vec matches 5.. run scoreboard players set #bow_len mt.vec 4
execute if score #bow_sq mt.vec matches 17.. run scoreboard players set #bow_len mt.vec 8
execute if score #bow_sq mt.vec matches 65.. run scoreboard players set #bow_len mt.vec 16
execute if score #bow_sq mt.vec matches 257.. run scoreboard players set #bow_len mt.vec 32
execute if score #bow_sq mt.vec matches 1025.. run scoreboard players set #bow_len mt.vec 64
execute if score #bow_sq mt.vec matches 4097.. run scoreboard players set #bow_len mt.vec 128
execute if score #bow_sq mt.vec matches 16385.. run scoreboard players set #bow_len mt.vec 256
execute if score #bow_sq mt.vec matches 65537.. run scoreboard players set #bow_len mt.vec 512
execute if score #bow_sq mt.vec matches 262145.. run scoreboard players set #bow_len mt.vec 1024
execute if score #bow_sq mt.vec matches 1048577.. run scoreboard players set #bow_len mt.vec 2048
execute if score #bow_sq mt.vec matches 4194305.. run scoreboard players set #bow_len mt.vec 4096
execute if score #bow_sq mt.vec matches 16777217.. run scoreboard players set #bow_len mt.vec 8192
execute if score #bow_sq mt.vec matches 67108865.. run scoreboard players set #bow_len mt.vec 16384
execute if score #bow_sq mt.vec matches 268435457.. run scoreboard players set #bow_len mt.vec 32768
function mttide:archer/refine
function mttide:archer/refine
function mttide:archer/refine
execute if score #bow_len mt.vec matches ..0 run scoreboard players set #bow_len mt.vec 1
