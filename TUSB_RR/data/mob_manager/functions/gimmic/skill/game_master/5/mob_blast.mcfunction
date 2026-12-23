#> mob_manager:gimmic/skill/game_master/5/mob_blast
#
# 
#
# @within function mob_manager:gimmic/skill/game_master/5/

# particle
    execute at @s run particle minecraft:explosion ~ ~ ~ 2 2 2 0.1 40 force
# sound
    execute at @s run playsound minecraft:entity.generic.explode player @a[distance=..60,tag=GameMasterBattle] ~ ~ ~ 1 1
# damage
    data modify storage score_damage: Argument set value {Damage:30.00,DamageType:"Projectile"}
    execute at @s as @a[distance=..6] run function score_damage:api/attack
data remove storage score_damage: Argument
# chat
    me §cうわあああああああ！！
    kill @s
