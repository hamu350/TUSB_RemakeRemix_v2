#> mob_manager:gimmic/skill/madfather/
# madfatherのスキル
execute if score @s MobCastTime matches 0..5 run function mob_manager:gimmic/skill/madfather/tp
execute if score @s MobCastTime matches 6..19 run function mob_manager:gimmic/skill/madfather/premagic
