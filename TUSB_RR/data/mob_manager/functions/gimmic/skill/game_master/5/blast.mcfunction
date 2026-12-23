#> mob_manager:gimmic/skill/game_master/5/blast
#
# 
#
# @within function mob_manager:gimmic/skill/game_master/5/

# particle
    execute as @e[limit=1,tag=GM] at @s run particle minecraft:explosion ~ ~ ~ 3 3 3 0.1 100 force
# sound
    execute as @e[limit=1,tag=GM] at @s run playsound minecraft:entity.generic.explode player @a[distance=..60,tag=GameMasterBattle] ~ ~ ~ 2 1
# damage
    data modify storage score_damage: Argument set value {Damage:200.00,DamageType:"Projectile"}
    execute as @a at @e[limit=1,tag=GM] if entity @s[distance=..10] run function score_damage:api/attack
data remove storage score_damage: Argument
