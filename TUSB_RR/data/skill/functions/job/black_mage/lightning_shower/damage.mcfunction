#> skill:job/black_mage/lightning_shower/damage
#
# 

data modify storage score_damage: Argument set value {Damage:60.00,DamageType:"None"}
# ダメージ
function score_damage:api/attack
data remove storage score_damage: Argument

# 回復
execute as @a[distance=..4] at @s run function skill:job/black_mage/lightning_shower/heal

# 演出
playsound item.totem.use master @a[distance=..8] ~ ~ ~ 0.2 2 0
particle witch ~ ~2 ~ 0.1 10 0.1 0.0 150 force @a[distance=..16]
