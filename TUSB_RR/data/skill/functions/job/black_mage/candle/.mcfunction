#> skill:job/black_mage/candle/
# キャンドルを召喚


tag @s add Candle
### タイマーに１秒後を設定
execute store result score _ TUSB run time query gametime
execute store result score @s CandleTimer run scoreboard players add _ TUSB 20

function skill:job/black_mage/candle/schedule/
