#> mob_manager:gimmic/skill/
# 敵のスキルやつ


# 20増えていく
scoreboard players add @s MobCastTime 20
# 400を超えたらスキル発動
execute if score @s MobCastTime matches 400.. run function mob_manager:gimmic/skill/invoke
