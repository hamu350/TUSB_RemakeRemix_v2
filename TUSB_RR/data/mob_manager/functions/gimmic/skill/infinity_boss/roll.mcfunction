#> mob_manager:gimmic/skill/infinity_boss/roll
#
#

# 乱数生成
    function api:random/update
    scoreboard players set _ TUSB 6
    scoreboard players operation @s Random %= _ TUSB
    scoreboard players add @s Random 1
# 前回と被ればやり直し
    execute if score @s Random = OldRoll Random run function mob_manager:gimmic/skill/infinity_boss/roll
