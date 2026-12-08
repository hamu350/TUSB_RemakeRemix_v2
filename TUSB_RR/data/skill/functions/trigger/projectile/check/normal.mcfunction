#> skill:trigger/projectile/check/normal
# ノーマル


tag @e[distance=..5,type=#lib:mob,tag=Enemy] add NearProjectile
scoreboard players operation @e[distance=..5,type=#lib:mob,tag=NearProjectile] PotentialSkill = @s ProjectileSkill
