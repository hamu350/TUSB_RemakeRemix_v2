#> tusb_remake:skill/black_mage/drain/player
# ドレインで吸う側

# 演出
execute as @e[tag=Taiso] at @e[distance=..16,type=#lib:mob,tag=Enemy,limit=6] run playsound entity.zombie.attack_iron_door master @a[distance=..16] ~ ~ ~ 0.5 1.4 0
execute as @e[tag=Taiso] at @e[distance=..16,type=#lib:mob,tag=Enemy,limit=6] run particle happy_villager ~ ~ ~ 0.1 10.0 0.1 0.0 50 force @a

# バフ
execute as @e[tag=Taiso] at @e[distance=..16,type=#lib:mob,tag=Enemy] as @a[distance=..16] run scoreboard players add @s HealCount 2
execute as @e[tag=Taiso] at @e[distance=..16,type=#lib:mob,tag=Enemy] as @a[distance=..16] run function player_manager:effect/clear_bad_effect

# damage
data modify storage score_damage: Argument set value {Damage:75.00,DamageType:"None"}
execute at @e[tag=Taiso] as @e[distance=..16,type=#lib:mob,tag=Enemy] run function score_damage:api/attack

# loop
execute if entity @e[tag=Taiso] run schedule function skill:job/ninja/taiso/player 10t
