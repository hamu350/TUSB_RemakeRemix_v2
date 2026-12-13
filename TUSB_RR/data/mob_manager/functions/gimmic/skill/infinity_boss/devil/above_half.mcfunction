#> mob_manager:gimmic/skill/infinity_boss/ad/above_half

me は§4§k?§r§4悪魔世界ノ黙示録§k?§rを唱えた！

# 乱数生成
    function api:random/update
    scoreboard players set _ TUSB 4
    scoreboard players operation @s Random %= _ TUSB
    scoreboard players add @s Random 1

    execute if score @s Random matches 0 run function mob_manager:gimmic/skill/white_rider/summon
    execute if score @s Random matches 1 run function mob_manager:gimmic/skill/red_rider/summon
    execute if score @s Random matches 2 run function mob_manager:gimmic/skill/black_rider/summon
    execute if score @s Random matches 3 run function mob_manager:gimmic/skill/pale_rider/summon
