#> skill:job/summoner/pompom_firework/spell
# ぽむぽむ花火を詠唱(627X)
# skill
scoreboard players operation @s ActivatedSkill = @s CurrentMode
scoreboard players operation @s MPConsumption = @s CurrentModeCost
# MP check
function skill:check_mp/
# act
scoreboard players operation _ ActivatedSkill = @s ActivatedSkill
execute if score _ ActivatedSkill matches 6270..6279 run function skill:job/summoner/pompom_firework/cast
