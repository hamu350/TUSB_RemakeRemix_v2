#> player_manager:volcano/
# ネザーでネザーラックを壊すと噴火


execute if predicate world_manager:area/nether run function world_manager:dimension/nether/volcano/eruption

scoreboard players reset @s MineNetherrack
