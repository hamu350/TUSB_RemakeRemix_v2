#> skill:job/white_mage/ignition/schedule/fly

# 演出
playsound entity.experience_orb.pickup master @a[distance=..32] ~ ~ ~ 0.3 2 0.05
particle end_rod ~ ~ ~ 3 3 3 0.1 3 force
particle flame ~ ~ ~ 3 3 3 0.1 3 force

# damage
execute as @e[distance=..10,type=#lib:mob,tag=Enemy,nbt=!{ActiveEffects:[{Id:23}]}] at @s run function skill:job/white_mage/ignition/schedule/hit

# バフ
execute as @e[type=player,distance=..20] at @s run effect give @s haste 10 3
execute as @e[type=player,distance=..20] at @s run effect give @s regeneration 10 4
execute as @e[type=player,distance=..20] at @s run effect give @s invisibility 1 6
execute as @e[type=player,distance=..20] at @s run function player_manager:effect/clear_bad_effect
execute as @e[type=player,distance=..20] at @s run scoreboard players add @s MP 1

data modify storage tusb_remake: _ set value true
