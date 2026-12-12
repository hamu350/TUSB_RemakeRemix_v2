#> mob_manager:boss/game_master/abyss
#
# 
#
# @within function mob_manager:boss/game_master/schedule

tellraw @a {"translate": "%sはポケットにシュートされた。","with": [{"selector": "@s"}]}

kill @s
