#> mob_manager:gimmic/skill/ygolunac/summon

# 演出
tellraw @a {"translate": "%s の§e§l攻撃力§rが§4§n§l元に戻った！","bold": true,"with": [{"selector": "@s"}]}

# aecを乗せる
execute positioned ~ ~1.8 ~ run kill @e[type=minecraft:area_effect_cloud,tag=Ygolunac.AEC,limit=1,sort=nearest,distance=..0.3]
summon minecraft:area_effect_cloud ~ ~ ~ {Color:16711680,Duration:60,Particle:"minecraft:entity_effect",Radius:0.7f,ReapplicationDelay:0,Tags:["MobCloud","Ygolunac.AEC"]}
ride @e[distance=0,type=minecraft:area_effect_cloud,limit=1,sort=nearest] mount @s

tag @s remove Ygolunac.A
tag @s add Ygolunac.B

# 攻撃力を戻す
attribute @s generic.attack_damage modifier remove 0-0-c1-0-3
