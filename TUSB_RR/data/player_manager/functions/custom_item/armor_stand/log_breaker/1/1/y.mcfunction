#> player_manager:custom_item/armor_stand/log_breaker/1/1/y
# 看板を設置する


execute positioned ~ ~-1 ~ if block ~ ~ ~ #minecraft:logs run setblock ~ ~ ~ minecraft:air destroy
execute positioned ~ ~00 ~ if block ~ ~ ~ #minecraft:logs run setblock ~ ~ ~ minecraft:air destroy
