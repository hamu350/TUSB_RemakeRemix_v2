#> world_manager:dimension/tocult_process/
# トカルトコルデのいろんな処理

## トカルトの松明処理
tag @s[tag=!SaveTorch] add RemoveTorch
tag @s[tag=SaveTorch] remove SaveTorch

# トカルト無効
execute if entity @e[distance=..5,type=armor_stand,tag=ISFInvalid] run scoreboard players set @s TocultInvalid 6

execute if score @s TocultInvalid matches 1.. run tag @s remove RemoveTorch
execute if score @s TocultInvalid matches 1.. run scoreboard players remove @s TocultInvalid 1

### トカルトに初めてきたプレイヤーに松明を渡す処理

### 水の中での松明消費判定
execute as @s[tag=RemoveTorch] at @s if block ~ ~0.5 ~ minecraft:water run tag @s add RemoveTorchInWater
tag @s[tag=RemoveTorchInWater,nbt={RootVehicle:{Entity:{id:"minecraft:boat"}}}] remove RemoveTorchInWater
### 松明消費
execute if entity @s[tag=RemoveTorch,tag=!RemoveTorchInWater] run function world_manager:dimension/tocult/process/out_of_water
execute if entity @s[tag=RemoveTorch,tag=RemoveTorchInWater] run function world_manager:dimension/tocult/process/in_water

### 村人の近くは敵が出ない
execute if entity @e[distance=..16,type=villager,tag=!Enemy,limit=1] run tag @s remove RemoveTorch

tag @s[tag=RemoveTorch] remove RemoveTorch

