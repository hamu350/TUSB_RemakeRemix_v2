#> debug:tick/invulnerable
#
# 
#
# @within function debug:tick/

execute if entity @s[tag=Doom] run function player_manager:effect/invisible/doom/clear
scoreboard players set @s PurgatoryInvalid 10
scoreboard players set @s TocultInvalid 10
