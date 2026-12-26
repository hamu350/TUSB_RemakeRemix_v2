#> mob_manager:gimmic/skill/white_rider/summon
# ホワイトライダーのスキル

me は死天召喚を唱えた！

# 乱数を生成 x4
function api:random/update
scoreboard players set _ TUSB 2
scoreboard players operation @s Random %= _ TUSB

execute if score @s Random matches 0 run function asset:mob/0130/summon/2.summon
execute if score @s Random matches 1 run function asset:mob/0198/summon/2.summon

function api:random/update
scoreboard players set _ TUSB 2
scoreboard players operation @s Random %= _ TUSB

execute if score @s Random matches 0 run function asset:mob/0130/summon/2.summon
execute if score @s Random matches 1 run function asset:mob/0198/summon/2.summon

function api:random/update
scoreboard players set _ TUSB 2
scoreboard players operation @s Random %= _ TUSB

execute if score @s Random matches 0 run function asset:mob/0130/summon/2.summon
execute if score @s Random matches 1 run function asset:mob/0198/summon/2.summon

function api:random/update
scoreboard players set _ TUSB 2
scoreboard players operation @s Random %= _ TUSB

execute if score @s Random matches 0 run function asset:mob/0130/summon/2.summon
execute if score @s Random matches 1 run function asset:mob/0198/summon/2.summon

