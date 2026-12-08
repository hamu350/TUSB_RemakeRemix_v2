#> player_manager:food/limit
# 満腹度を制限する


execute if score @s FoodMax < @s Food run effect give @s minecraft:hunger 1 127 true
execute unless score @s FoodMax < @s Food run effect clear @s minecraft:hunger
execute unless score @s FoodMax < @s Food run scoreboard players reset @s FoodMax
