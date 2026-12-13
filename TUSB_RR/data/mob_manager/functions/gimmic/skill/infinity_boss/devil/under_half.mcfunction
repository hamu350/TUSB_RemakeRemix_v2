#> mob_manager:gimmic/skill/infinity_boss/devil/under_half

me は§4§k?§r§4侵食：悪魔世界§k?§rを唱えた！

# 乱数を生成 x2
function api:random/update
scoreboard players set _ TUSB 3
scoreboard players operation @s Random %= _ TUSB

execute if score @s Random matches 0 run function asset:mob/4110/summon/2.summon
execute if score @s Random matches 1 run function asset:mob/4000/summon/2.summon
execute if score @s Random matches 2 run function asset:mob/4301/summon/2.summon

function api:random/update
scoreboard players set _ TUSB 3
scoreboard players operation @s Random %= _ TUSB

execute if score @s Random matches 0 run function asset:mob/4110/summon/2.summon
execute if score @s Random matches 1 run function asset:mob/4000/summon/2.summon
execute if score @s Random matches 2 run function asset:mob/4301/summon/2.summon
