#> skill:job/white_mage/lullaby/apply

# 演出
particle happy_villager ~ ~1 ~ 0.5 0.5 0.5 0 30 force
function player_manager:effect/clear_bad_effect

# バフ
effect give @s absorption 60 10 true
effect give @s haste 60 3 true
effect give @s regeneration 60 3 true
effect give @s minecraft:fire_resistance 60 126 true
effect give @s minecraft:water_breathing 60 126 true
effect give @s slowness 2 126 true
effect give @s blindness 3 126 true
