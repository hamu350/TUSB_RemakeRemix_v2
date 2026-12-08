#> skill:job/summoner/ponpon/spell
# ぽんぽんを詠唱(620X)


###
scoreboard players operation @s ActivatedSkill = @s CurrentMode
scoreboard players operation @s MPConsumption = @s CurrentModeCost
### MPチェック
function skill:check_mp/

scoreboard players operation _ ActivatedSkill = @s ActivatedSkill
execute if score _ ActivatedSkill matches 6230..6239 run function skill:job/summoner/ponpon/cast
