#> player_manager:inventory_event/trade_event/
# 職業変更の処理

# 職業変更
    execute store result storage tusb_remake: _ int 1 run clear @s minecraft:paper{JobChange:true} 0
    execute unless data storage tusb_remake: {_:0} at @s run function player_manager:job/change/

# 釣りチケットを入手した時
    execute store result storage tusb_remake: _ int 1 run clear @s minecraft:paper{FishingGame:true} 0
    execute unless data storage tusb_remake: {_:0} at @s run function player_manager:inventory_event/trade_event/fishing

# reset
    scoreboard players reset @s TradedVillager

