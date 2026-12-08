#> skill:job/black_mage/candle/place
# キャンドルを召喚


setblock ~ ~ ~ light[level=14] keep
playsound minecraft:block.fire.ambient master @a ~ ~ ~ 0.5 2 0
particle minecraft:soul_fire_flame ~ ~1 ~ 0.2 0.5 0.2 0 20 force
