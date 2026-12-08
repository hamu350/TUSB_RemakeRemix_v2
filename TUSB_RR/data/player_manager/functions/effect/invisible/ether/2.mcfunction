#> player_manager:effect/invisible/ether/2
# 透明化がかかっている場合、それに応じて特殊効果をかける


scoreboard players add @s MP 100
scoreboard players operation @s MP < @s MPMax
