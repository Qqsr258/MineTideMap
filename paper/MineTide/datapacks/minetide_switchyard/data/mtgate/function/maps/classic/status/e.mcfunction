execute unless dimension minecraft:overworld run return 0
execute if score #ea mt.gate matches 0 if score #eb mt.gate matches 0 run tellraw @s {"translate":"minetide.text.43943c2a08bf","fallback":"橙队  外闸开 / 内闸闭  ·  怪潮走主路 → 下层转运道","color":"gold","italic":false}
execute if score #ea mt.gate matches 0 if score #eb mt.gate matches 1 run tellraw @s {"translate":"minetide.text.c4c9144de884","fallback":"橙队  外闸开 / 内闸闭  ·  怪潮走主路 → 上层栈道","color":"gold","italic":false}
execute if score #ea mt.gate matches 1 if score #eb mt.gate matches 0 run tellraw @s {"translate":"minetide.text.dab48dd17fb7","fallback":"橙队  内闸开 / 外闸闭  ·  怪潮走侧矿道 → 下层转运道","color":"gold","italic":false}
execute if score #ea mt.gate matches 1 if score #eb mt.gate matches 1 run tellraw @s {"translate":"minetide.text.ad7ba29917e7","fallback":"橙队  内闸开 / 外闸闭  ·  怪潮走侧矿道 → 上层栈道","color":"gold","italic":false}
