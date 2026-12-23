#> skill:job/black_mage/shadow/loop/target

# ダメージ
data modify storage score_damage: Argument set value {Damage:2000.00,DamageType:"Projectile"}
function score_damage:api/attack
data remove storage score_damage: Argument

# 演出
particle minecraft:witch ~ ~1 ~ 0.1 5 0.1 1 200 force @a[distance=..24]
particle dust 0.027 0.051 0.373 1 ~ ~1 ~ 0.1 5 0.1 0.7 150 force @a[distance=..24]
playsound item.totem.use master @a[distance=..24] ~ ~ ~ 0.3 1.6 0
playsound item.trident.thunder master @a[distance=..24] ~ ~ ~ 0.3 2 0
