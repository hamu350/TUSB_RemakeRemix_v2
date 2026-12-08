#> player_manager:custom_item/armor_stand/log_breaker/1/1
# 看板を設置する


function player_manager:custom_item/armor_stand/log_breaker/1/1/x
execute positioned ~-9 ~-1 ~-9 align xyz as @e[dx=18,dy=1,dz=18,type=item,tag=] at @s run function player_manager:custom_item/armor_stand/log_breaker/1/2
