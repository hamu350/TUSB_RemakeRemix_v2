#> skill:job/black_mage/candle/schedule/check
### キャンドルの効果判定


data modify storage tusb_remake: candle_distance set value 40
playsound minecraft:block.fire.ambient master @s ~ ~ ~ 0.5 2 0

execute positioned ^ ^ ^0.25 run function skill:job/black_mage/candle/schedule/search
