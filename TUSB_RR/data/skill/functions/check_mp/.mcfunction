#> skill:check_mp/
## チュートリアルの残りの看板の設定


### スニーク
execute if predicate player_manager:is_sneaking run function skill:check_mp/sneak

### 空腹ペナルティ
scoreboard players set _ TUSB 5
execute if entity @s[nbt={ActiveEffects:[{Id:17}]}] run scoreboard players operation @s MPConsumption *= _ TUSB

### エナジーセーブ
execute if entity @s[tag=EnergySave] run function skill:check_mp/energy_save

### MP不足判定
execute if score @s MP < @s MPConsumption run function skill:check_mp/lack_of_mp

### 発動可能ならMP消費
execute if score @s ActivatedSkill matches 1.. run scoreboard players operation @s MP -= @s MPConsumption
