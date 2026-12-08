#> skill:job/black_mage/candle/schedule/place
# キャンドルを召喚


particle soul_fire_flame ~ ~ ~ 0.1 0.1 0.1 0 2 force
execute if score @s CandleTimer = _ TUSB run function skill:job/black_mage/candle/place
