execute if score #bow_len mt.vec matches 0 run return 0
scoreboard players operation #bow_tmp mt.vec = #bow_sq mt.vec
scoreboard players operation #bow_tmp mt.vec /= #bow_len mt.vec
scoreboard players operation #bow_len mt.vec += #bow_tmp mt.vec
scoreboard players operation #bow_len mt.vec /= #bow_two mt.vec
