#> skill:job/archer/ace/hit/

# 回復
scoreboard players add @a[distance=..16] HealCount 10
execute at @a[distance=..16] run particle heart ~ ~ ~ 0.5 0.5 0.5 0 5 force @a[distance=..4]

# ダメージ
data modify storage score_damage: Argument set value {Damage:1500.00,DamageType:"Projectile"}
execute as @e[distance=..8,type=#lib:mob,tag=Enemy] run function score_damage:api/attack
data remove storage score_damage: Argument
