#> skill:job/black_mage/lightning_shower/summon

# summon
kill @e[type=minecraft:armor_stand,tag=Shower]
summon minecraft:armor_stand ~ ~ ~ {Tags:[Shower,CooldownRequired],PortalCooldown:220,Marker:true,Invisible:true,Invulnerable:true,Small:true,NoGravity:true,NoBasePlate:true}

# 演出
playsound block.beacon.deactivate master @a[distance=..16] ~ ~ ~ 2 1 0.1

# loop
schedule function skill:job/black_mage/lightning_shower/loop 1s
