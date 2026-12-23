#> skill:job/archer/ace/schedule/fly

# 回復
scoreboard players add @a[distance=..32] HealCount 4
execute as @a[distance=..32] run function player_manager:effect/clear_bad_effect

# hit
execute as @e[distance=..32,type=#lib:mob,tag=Enemy,nbt=!{ActiveEffects:[{Id:23}]}] at @s run function skill:job/archer/ace/schedule/hit

# 演出
playsound entity.experience_orb.pickup master @a[distance=..32] ~ ~ ~ 0.3 2 0.05
particle end_rod ~ ~0.2 ~ 2 2 2 0.1 50 force

data modify storage tusb_remake: _ set value true
