#> mob_manager:gimmic/skill/summon/random_rider
#
# ランダムにライダーを召喚
#
# @within function mob_manager:gimmic/skill/infinity_boss/devil/under_half


# 乱数を生成
function api:random/update
scoreboard players set _ TUSB 4
scoreboard players operation @s Random %= _ TUSB

# 黒
execute if score @s Random matches 0 run function asset:mob/0811.black_rider/summon/2.summon

# 白
execute if score @s Random matches 1 run function asset:mob/0812.white_rider/summon/2.summon

# 赤
execute if score @s Random matches 2 run function asset:mob/0813.red_rider/summon/2.summon

# 青
execute if score @s Random matches 3 run function asset:mob/0814.pale_rider/summon/2.summon
