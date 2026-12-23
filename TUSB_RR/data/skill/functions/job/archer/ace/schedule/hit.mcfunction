#> skill:job/archer/ace/schedule/hit

# マルチヒット防止のエフェクト
effect give @s minecraft:saturation 10 127 true

# 演出
execute at @s run playsound minecraft:block.beacon.ambient master @a[distance=..32] ~ ~ ~ 1.0 2 0.0
execute at @s run particle happy_villager ~ ~ ~ 1 1 1 0.25 100 force
data modify storage score_damage: Argument set value {Damage:100.00,DamageType:"Projectile"}

# ダメージ
function score_damage:api/attack
data remove storage score_damage: Argument
