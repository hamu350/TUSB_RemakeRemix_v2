#> player_manager:custom_item/armor_stand/log_breaker/2/
# 看板を設置する


execute as @e[type=item,tag=LogBreakerItem] at @s run function player_manager:custom_item/armor_stand/log_breaker/2/1
execute if entity @e[type=item,tag=LogBreakerItem] run schedule function player_manager:custom_item/armor_stand/log_breaker/2/ 1t
