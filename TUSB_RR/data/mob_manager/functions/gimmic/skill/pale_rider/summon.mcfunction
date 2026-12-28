#> mob_manager:gimmic/skill/pale_rider/summon
# ペイルライダーのスキル

me は死魔召喚を唱えた！

# 乱数を生成 x4
function api:random/update
scoreboard players set _ TUSB 3
scoreboard players operation @s Random %= _ TUSB

execute if score @s Random matches 0 run function asset:mob/0227/summon/2.summon
execute if score @s Random matches 1 run function asset:mob/0295/summon/2.summon
execute if score @s Random matches 2 run function asset:mob/0480/summon/2.summon

function api:random/update
scoreboard players set _ TUSB 3
scoreboard players operation @s Random %= _ TUSB

execute if score @s Random matches 0 run function asset:mob/0227/summon/2.summon
execute if score @s Random matches 1 run function asset:mob/0295/summon/2.summon
execute if score @s Random matches 2 run function asset:mob/0480/summon/2.summon

function api:random/update
scoreboard players set _ TUSB 3
scoreboard players operation @s Random %= _ TUSB

execute if score @s Random matches 0 run function asset:mob/0227/summon/2.summon
execute if score @s Random matches 1 run function asset:mob/0295/summon/2.summon
execute if score @s Random matches 2 run function asset:mob/0480/summon/2.summon

function api:random/update
scoreboard players set _ TUSB 3
scoreboard players operation @s Random %= _ TUSB

execute if score @s Random matches 0 run function asset:mob/0227/summon/2.summon
execute if score @s Random matches 1 run function asset:mob/0295/summon/2.summon
execute if score @s Random matches 2 run function asset:mob/0480/summon/2.summon
