#> skill:job/white_mage/cure/spell
# ケアルを詠唱(420X)


###
scoreboard players operation @s ActivatedSkill = @s CurrentMode
scoreboard players operation @s MPConsumption = @s CurrentModeCost
### MPチェック
function skill:check_mp/

scoreboard players operation _ ActivatedSkill = @s ActivatedSkill
execute if score _ ActivatedSkill matches 4200..4209 run function skill:job/white_mage/cure/cast
