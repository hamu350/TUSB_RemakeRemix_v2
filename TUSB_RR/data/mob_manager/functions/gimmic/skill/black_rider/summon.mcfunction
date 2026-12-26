#> mob_manager:gimmic/skill/black_rider/summon
# ブラックライダーのスキル

me は死霊召喚を唱えた！

# 乱数を生成 x4
function api:random/update
scoreboard players set _ TUSB 3
scoreboard players operation @s Random %= _ TUSB

execute if score @s Random matches 0 run function asset:mob/0019/summon/2.summon
execute if score @s Random matches 1 run function asset:mob/0041/summon/2.summon
execute if score @s Random matches 2 run function asset:mob/0042/summon/2.summon

function api:random/update
scoreboard players set _ TUSB 3
scoreboard players operation @s Random %= _ TUSB

execute if score @s Random matches 0 run function asset:mob/0019/summon/2.summon
execute if score @s Random matches 1 run function asset:mob/0041/summon/2.summon
execute if score @s Random matches 2 run function asset:mob/0042/summon/2.summon

function api:random/update
scoreboard players set _ TUSB 3
scoreboard players operation @s Random %= _ TUSB

execute if score @s Random matches 0 run function asset:mob/0019/summon/2.summon
execute if score @s Random matches 1 run function asset:mob/0041/summon/2.summon
execute if score @s Random matches 2 run function asset:mob/0042/summon/2.summon

function api:random/update
scoreboard players set _ TUSB 3
scoreboard players operation @s Random %= _ TUSB

execute if score @s Random matches 0 run function asset:mob/0019/summon/2.summon
execute if score @s Random matches 1 run function asset:mob/0041/summon/2.summon
execute if score @s Random matches 2 run function asset:mob/0042/summon/2.summon
