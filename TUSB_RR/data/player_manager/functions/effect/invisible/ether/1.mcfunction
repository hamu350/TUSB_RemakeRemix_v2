#> player_manager:effect/invisible/ether/1
# 透明化がかかっている場合、それに応じて特殊効果をかける


scoreboard players add @s MP 50
scoreboard players operation @s MP < @s MPMax
