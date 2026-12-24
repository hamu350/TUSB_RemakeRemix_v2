#> skill:job/knight/waltz/summon

# 演出
playsound entity.wither.ambient master @a[distance=..16] ~ ~ ~ 1 1.9 0

# バフ
execute as @a[distance=..15] at @s run effect give @s strength 10 20

# summon
execute at @s run summon minecraft:armor_stand ~ ~ ~ {Tags:[Waltz,CooldownRequired],PortalCooldown:80,Marker:true,Invisible:true,Invulnerable:true,Small:true,NoGravity:true,NoBasePlate:true}
schedule function skill:job/knight/waltz/hit 10t
