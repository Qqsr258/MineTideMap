function mtgame:match/cancel_start
tellraw @a[tag=mtg.member] {"translate":"minetide.text.ce63a76cb9d8","fallback":"参赛人数已变化，请重新开局。","color":"yellow"}
