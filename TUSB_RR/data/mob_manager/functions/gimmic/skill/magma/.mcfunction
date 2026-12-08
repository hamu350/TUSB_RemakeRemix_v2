#> mob_manager:gimmic/skill/magma/
# はぐれマグマのスキル


execute if score @s MobCastTime matches 0..7 run function mob_manager:gimmic/skill/magma/explode/
execute if score @s MobCastTime matches 8..19 run function mob_manager:gimmic/skill/magma/escape/
