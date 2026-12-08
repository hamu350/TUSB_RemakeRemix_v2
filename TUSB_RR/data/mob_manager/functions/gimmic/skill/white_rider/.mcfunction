#> mob_manager:gimmic/skill/white_rider/
# ホワイトライダーのスキル


execute if score @s MobCastTime matches 0..10 run function mob_manager:gimmic/skill/white_rider/summon
execute if score @s MobCastTime matches 11..19 run function mob_manager:gimmic/skill/white_rider/magic
