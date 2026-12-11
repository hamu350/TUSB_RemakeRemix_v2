#> player_manager:block_interact/button_event/incinerator

# DamageAECを生やします
summon area_effect_cloud ~ ~ ~ {Duration:12,Age:4,Radius:0.5,CustomName:'{"text":"焼却炉","coler":"red"}',Effects:[{Id:7,Duration:2,Amplifier:10}]}
playsound minecraft:item.firecharge.use block @s ~ ~ ~ 1 1 0
kill @e[distance=..0.6,type=minecraft:item]
