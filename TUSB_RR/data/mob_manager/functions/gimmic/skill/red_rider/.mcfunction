#> mob_manager:gimmic/skill/red_rider/
# レッドライダーのスキル


execute if score @s MobCastTime matches 0..10 run function mob_manager:gimmic/skill/red_rider/summon
execute if score @s MobCastTime matches 11..19 run function mob_manager:gimmic/skill/red_rider/magic/
