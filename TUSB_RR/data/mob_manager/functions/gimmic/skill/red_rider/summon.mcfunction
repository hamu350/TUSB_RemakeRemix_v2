#> mob_manager:gimmic/skill/red_rider/summon
# レッドライダーのスキル


me は死兵召喚を唱えた！

# 乱数を生成 x4
function api:random/update
scoreboard players set _ TUSB 2
scoreboard players operation @s Random %= _ TUSB

execute if score @s Random matches 0 run function asset:mob/0367/summon/2.summon
execute if score @s Random matches 1 run function asset:mob/0370/summon/2.summon

function api:random/update
scoreboard players set _ TUSB 2
scoreboard players operation @s Random %= _ TUSB

execute if score @s Random matches 0 run function asset:mob/0367/summon/2.summon
execute if score @s Random matches 1 run function asset:mob/0370/summon/2.summon

function api:random/update
scoreboard players set _ TUSB 2
scoreboard players operation @s Random %= _ TUSB

execute if score @s Random matches 0 run function asset:mob/0367/summon/2.summon
execute if score @s Random matches 1 run function asset:mob/0370/summon/2.summon

function api:random/update
scoreboard players set _ TUSB 2
scoreboard players operation @s Random %= _ TUSB

execute if score @s Random matches 0 run function asset:mob/0367/summon/2.summon
execute if score @s Random matches 1 run function asset:mob/0370/summon/2.summon
