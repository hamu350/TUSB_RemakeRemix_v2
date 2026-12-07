#> mob_manager:boss/infinity_boss/tagremove
# ボス戦中に離脱してボス戦が終わったころに入った人に実行

# 待機部屋に転送
execute at @s if entity @e[type=armor_stand,distance=..60,tag=Boss_Marker.C] run tp @s -2709 74 -379 0 0
execute at @s if entity @e[type=armor_stand,distance=..60,tag=Boss_Marker.C] run clear @s

# タグ消し
tag @s remove GameMasterBattle
