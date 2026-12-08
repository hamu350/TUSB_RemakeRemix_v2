#> skill:trigger/projectile/check_hit
# 飛んでるのが当たった敵


execute if entity @s[nbt={HurtTime:10s}] run function skill:trigger/projectile/hit
tag @s remove NearProjectile
