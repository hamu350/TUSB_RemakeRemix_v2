#> mob_manager:gimmic/skill/game_master/pale_rider/summon
# ペイルライダーのスキル

# me
    me §2さあ...出ておいで...

# 乱数を生成 x3
function api:random/update
scoreboard players set _ TUSB 3
scoreboard players operation @s Random %= _ TUSB

execute if score @s Random matches 0 run function asset:mob/0268/summon/2.summon
execute if score @s Random matches 1 run function asset:mob/0451/summon/2.summon
execute if score @s Random matches 2 run function asset:mob/0210/summon/2.summon

function api:random/update
scoreboard players set _ TUSB 3
scoreboard players operation @s Random %= _ TUSB

execute if score @s Random matches 0 run function asset:mob/0268/summon/2.summon
execute if score @s Random matches 1 run function asset:mob/0451/summon/2.summon
execute if score @s Random matches 2 run function asset:mob/0210/summon/2.summon

function api:random/update
scoreboard players set _ TUSB 3
scoreboard players operation @s Random %= _ TUSB

execute if score @s Random matches 0 run function asset:mob/0268/summon/2.summon
execute if score @s Random matches 1 run function asset:mob/0451/summon/2.summon
execute if score @s Random matches 2 run function asset:mob/0210/summon/2.summon
