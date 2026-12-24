#> skill:job/white_mage/ora/cast

# 演出
playsound entity.illusioner.prepare_blindness master @a[distance=..32] ~ ~ ~ 2 1.2 0.1
particle end_rod ~ ~0.5 ~ 15 15 15 1 700 force @a[distance=..64]

# バフ
effect give @a[distance=..15] haste 30 1
effect give @a[distance=..15] regeneration 30 3
execute as @a[distance=..15] run function player_manager:effect/clear_bad_effect
execute as @a[distance=..15] run scoreboard players add @s HealCount 15

# ダメージ
data modify storage score_damage: Argument set value {Damage:500.00,DamageType:"Projectile"}
execute as @e[distance=..15,sort=nearest,limit=5,type=#lib:mob,tag=Enemy] run function score_damage:api/attack
data remove storage score_damage: Argument
