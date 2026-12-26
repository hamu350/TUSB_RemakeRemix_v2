#> mob_manager:gimmic/skill/
# 敵のスキルやつ

# 20 (+10) (+20)
scoreboard players add @s MobCastTime 20
scoreboard players add @s[tag=FastCast] MobCastTime 10
scoreboard players add @s[tag=TooFastCast] MobCastTime 20
# 400を超えたらスキル発動
execute if score @s MobCastTime matches 400.. run function mob_manager:gimmic/skill/invoke
