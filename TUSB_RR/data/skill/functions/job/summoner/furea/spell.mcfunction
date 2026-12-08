#> skill:job/summoner/fill/spell
# フィールを詠唱(620X)


###
scoreboard players operation @s ActivatedSkill = @s CurrentMode
scoreboard players operation @s MPConsumption = @s CurrentModeCost
### MPチェック
function skill:check_mp/

scoreboard players operation _ ActivatedSkill = @s ActivatedSkill
execute if score _ ActivatedSkill matches 6310..6319 run function skill:job/summoner/furea/cast
