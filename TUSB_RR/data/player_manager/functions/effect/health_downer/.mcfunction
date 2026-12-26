#> player_manager:effect/health_downer/
#
# ヘルスダウナーを付与
#
# @within function core:clock/main

# HPを1列に
execute if score @s HP matches 20.. run scoreboard players set @s ScoreToHealth 2000
effect clear @s minecraft:health_boost
