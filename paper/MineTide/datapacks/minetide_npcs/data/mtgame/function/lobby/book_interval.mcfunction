execute unless data block 46 140 34 Book.components."minecraft:written_book_content"{author:"MineTide"} run return 0
execute unless data block 46 140 34 Book.components."minecraft:written_book_content".pages[7] run data modify block 46 140 34 Book.components."minecraft:written_book_content".pages append value {"raw":"{\"text\":\"\"}"}
execute store result storage mtgame:lobby book.value int 1 run scoreboard players get #wavegap mtg.match
function mtgame:lobby/book_interval_value with storage mtgame:lobby book
scoreboard players operation #book_gap mtg.match = #wavegap mtg.match
