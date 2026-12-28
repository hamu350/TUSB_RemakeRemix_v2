#> mob_manager:gimmic/skill/madfather/
# madfatherのスキル
execute if score @s MobCastTime matches 0..10 run function mob_manager:gimmic/skill/madfather/summon
execute if score @s MobCastTime matches 11..19 run function mob_manager:gimmic/skill/madfather/premagic
