#> debug:entity/trade_remove

execute as @s at @s run data remove entity @e[limit=1,sort=nearest,type=villager,distance=..3] Offers.Recipes[-1]
