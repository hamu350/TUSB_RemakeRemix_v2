#> debug:tick/spawner
#
# 
#
# @within function debug:tick/

execute as @e[distance=..100,type=minecraft:spawner_minecart,tag=Spawner] run data merge entity @s {Delay:1s}
