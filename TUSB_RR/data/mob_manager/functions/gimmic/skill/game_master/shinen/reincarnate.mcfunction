#> mob_manager:gimmic/skill/game_master/shinen/reincarnate
# 深淵様のスキル

# me
    me §5リーンカーネイト！

# 乱数を生成 x3
function api:random/update
scoreboard players set _ TUSB 7
scoreboard players operation @s Random %= _ TUSB

execute if score @s Random matches 0 run function asset:mob/0193/summon/2.summon
execute if score @s Random matches 1 run function asset:mob/0158/summon/2.summon
execute if score @s Random matches 3 run function asset:mob/0160/summon/2.summon
execute if score @s Random matches 4 run function asset:mob/0162/summon/2.summon
execute if score @s Random matches 5 run function asset:mob/0159/summon/2.summon
execute if score @s Random matches 6 run function asset:mob/0163/summon/2.summon

function api:random/update
scoreboard players set _ TUSB 7
scoreboard players operation @s Random %= _ TUSB

execute if score @s Random matches 0 run function asset:mob/0193/summon/2.summon
execute if score @s Random matches 1 run function asset:mob/0158/summon/2.summon
execute if score @s Random matches 3 run function asset:mob/0160/summon/2.summon
execute if score @s Random matches 4 run function asset:mob/0162/summon/2.summon
execute if score @s Random matches 5 run function asset:mob/0159/summon/2.summon
execute if score @s Random matches 6 run function asset:mob/0163/summon/2.summon

function api:random/update
scoreboard players set _ TUSB 7
scoreboard players operation @s Random %= _ TUSB

execute if score @s Random matches 0 run function asset:mob/0193/summon/2.summon
execute if score @s Random matches 1 run function asset:mob/0158/summon/2.summon
execute if score @s Random matches 3 run function asset:mob/0160/summon/2.summon
execute if score @s Random matches 4 run function asset:mob/0162/summon/2.summon
execute if score @s Random matches 5 run function asset:mob/0159/summon/2.summon
execute if score @s Random matches 6 run function asset:mob/0163/summon/2.summon
