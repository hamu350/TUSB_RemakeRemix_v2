#> mob_manager:gimmic/skill/shinsei/
#
# 新星様のスキル
#
# TP/毒スプ/ペスクロ/新星眷属/深淵眷属/時間加速
# ペスクロ/時間加速を削除
execute if score @s MobCastTime matches 0..4 run function mob_manager:gimmic/skill/shinen/teleport
execute if score @s MobCastTime matches 5..9 run function mob_manager:gimmic/skill/shinsei/poison_spread
execute if score @s MobCastTime matches 10..11 run function mob_manager:gimmic/skill/shinsei/time_manipulation/
execute if score @s MobCastTime matches 15..19 run function mob_manager:gimmic/skill/shinen/reincarnate
