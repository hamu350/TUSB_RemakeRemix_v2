#> player_manager:block_interact/button_event/super_craft/result/ok
# 結果が変化していたら


execute positioned -2739 90 -362 run playsound minecraft:block.anvil.use master @a[distance=..12] ~ ~ ~ 1 1.587
particle happy_villager -2739 92 -362 1 1 1 0 50 force
clone -1875 8 -96 -1875 8 -96 -2739 90 -362
