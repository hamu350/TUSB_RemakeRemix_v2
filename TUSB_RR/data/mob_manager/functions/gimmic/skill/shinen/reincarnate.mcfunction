#> mob_manager:gimmic/skill/shinen/reincarnate
# 深淵様のスキル

# 傲慢:0: Superbia
# 強欲:1: Avaritia
# 嫉妬:2: Invidia
# 憤怒:3: Ira
# 色欲:4: Luxuria
# 暴食:5: Gula / Piscis
# 怠惰:6: Pigritia / Acedia

me はリーンカーネイトを唱えた！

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
