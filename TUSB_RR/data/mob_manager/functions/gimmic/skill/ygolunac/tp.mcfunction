#> mob_manager:gimmic/skill/ygolunac/magic

# 演出
tellraw @a {"translate": "%s の§e§l攻撃力§rが§9§l§n下がった！","bold": true,"with": [{"selector": "@s"}]}
tellraw @a {"translate": "%s は§5§l§n門ノ創造§rを唱えた！","bold": true,"with": [{"selector": "@s"}]}

particle witch ~ ~ ~ ~ ~ ~ 0 20 force @a[distance=..8]
playsound minecraft:entity.enderman.teleport master @a[distance=..8] ~ ~ ~ 1.0 1 0.0

# aecを乗せる
execute positioned ~ ~1.8 ~ run kill @e[type=minecraft:area_effect_cloud,tag=Ygolunac.AEC,limit=1,sort=nearest,distance=..0.3]
summon minecraft:area_effect_cloud ~ ~ ~ {Color:255,Duration:60,Particle:"minecraft:entity_effect",Radius:0.7f,ReapplicationDelay:0,Tags:["MobCloud","Ygolunac.AEC"]}
ride @e[distance=0,type=minecraft:area_effect_cloud,limit=1,sort=nearest] mount @s

# 攻撃力 0
attribute @s generic.attack_damage modifier add 0-0-c1-0-3 "Weakening" -100 multiply

# TP 
tp @s @p[distance=..128,gamemode=!spectator]

scoreboard players reset @s MobCastTime
