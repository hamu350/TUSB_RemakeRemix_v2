#> skill:job/summoner/fill/adventure
# フィールを詠唱(620X)


tellraw @s {"text":"アドベンチャーエリアでは使えません。","color":"dark_red","bold":true}

scoreboard players operation @s MP += @s MPConsumption
scoreboard players set _ ActivatedSkill 0
