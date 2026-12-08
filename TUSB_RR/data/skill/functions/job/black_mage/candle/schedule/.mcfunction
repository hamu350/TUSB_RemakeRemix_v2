#> skill:job/black_mage/candle/schedule/
### キャンドルの効果判定


execute store result score _ TUSB run time query gametime
execute as @a[tag=Candle] if score @s CandleTimer >= _ TUSB at @s anchored eyes positioned ^ ^ ^ anchored feet run function skill:job/black_mage/candle/schedule/check
execute as @a[tag=Candle] if score @s CandleTimer <= _ TUSB run tag @s remove Candle

execute if entity @a[tag=Candle] in minecraft:overworld run schedule function skill:job/black_mage/candle/schedule/ 1t
