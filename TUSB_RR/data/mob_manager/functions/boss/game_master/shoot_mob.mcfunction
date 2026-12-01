#> mob_manager:boss/game_master/abyss
#
# 
#
# @within function mob_manager:boss/game_master/schedule

execute if entity @s[tag=GM8] run tellraw @a[distance=..60] {"translate": "エイトボールをシュートした！"}
execute as @e[tag=GM,limit=1] at @s run function mob_manager:gimmic/skill/game_master/stan
tag @s add Garbage
