#> skill:job/archer/crazy/summon

# 召喚
kill @e[type=minecraft:armor_stand,tag=Crazy]
summon minecraft:armor_stand ~ ~ ~ {Tags:[Crazy,CooldownRequired],PortalCooldown:220,Marker:true,Invisible:true,Invulnerable:true,Small:true,NoGravity:true,NoBasePlate:true}

# ダメージ
data modify storage score_damage: Argument set value {Damage:1500.00,DamageType:"None"}
function score_damage:api/attack
data remove storage score_damage: Argument

# 演出
playsound item.totem.use master @a[distance=..16] ~ ~ ~ 1 1.2 0
particle end_rod ~ ~4 ~ 0.25 7 0.25 0.0 70 force
particle glow ~ ~4 ~ 0.25 7 0.25 0.0 100 force

# スケジュール起動
schedule function skill:job/archer/crazy/loop 20t
