#> skill:job/archer/crazy/hit

# ダメージ
data modify storage score_damage: Argument set value {Damage:50,DamageType:"None"}
execute at @e[tag=Crazy] as @e[distance=..30,type=#lib:mob,tag=Enemy] run function score_damage:api/attack
data remove storage score_damage: Argument

# バフ
execute at @e[tag=Crazy] as @a[distance=..10] run tag @s add EnergySave
execute as @e[tag=Crazy] as @a[distance=..10] run function player_manager:effect/clear_bad_effect
execute at @e[tag=Crazy] as @a[distance=..10] run effect give @s minecraft:haste 5 2
execute at @e[tag=Crazy] as @a[distance=..10] run effect give @s regeneration 5 3
execute at @e[tag=Crazy] as @a[distance=..10] run effect give @s resistance 5 2
execute at @e[tag=Crazy] as @a[distance=..10] run scoreboard players add @a[distance=..15] HealCount 4

# 演出
execute as @e[tag=Crazy] at @e[distance=..30,type=#lib:mob,tag=Enemy,limit=5] run function skill:job/archer/crazy/vfx

# loop
execute if entity @e[tag=Crazy] run schedule function skill:job/archer/crazy/loop 20t
