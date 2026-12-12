#> mob_manager:gimmic/skill/summon/random_rider
#
# ランダムに強化ライダーを召喚
#
# @within function mob_manager:gimmic/skill/game_master/

# 乱数を生成
function api:random/update
scoreboard players set _ TUSB 4
scoreboard players operation @s Random %= _ TUSB

# 黒
execute if score @s Random matches 0 run function asset:mob/3001/summon/2.summon

# 白
execute if score @s Random matches 1 run function asset:mob/3002/summon/2.summon

# 赤
execute if score @s Random matches 2 run function asset:mob/3003/summon/2.summon

# 青
execute if score @s Random matches 3 run function asset:mob/3004/summon/2.summon
