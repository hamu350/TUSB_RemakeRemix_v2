#> skill:job/black_mage/shadow/apply

# tp
execute as @e[distance=..15,tag=Enemy,limit=1,sort=nearest] run tp @e[distance=..15,tag=Enemy] @s

# 演出
playsound entity.lightning_bolt.thunder master @a[distance=..30] ~ ~ ~ 0.3 1 0.1
execute at @e[distance=..15,tag=Enemy,type=#lib:mob,limit=1,sort=nearest] run function skill:job/black_mage/shadow/vfx

# loop
schedule function skill:job/black_mage/shadow/schedule/ 25t
