#> player_manager:effect/invisible/ether/3
# 透明化がかかっている場合、それに応じて特殊効果をかける


scoreboard players add @s MP 200
scoreboard players operation @s MP < @s MPMax
