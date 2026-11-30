#> mob_manager:boss/game_master/abyss
#
# 
#
# @within function mob_manager:boss/game_master/schedule

execute if entity @s[tag=GM8] run tellraw @a[distance=..60] {"translate": "エイトボールをシュートした！"}

tag @s add Garbage
