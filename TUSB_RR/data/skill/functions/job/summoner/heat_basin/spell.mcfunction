#> skill:job/summoner/heat_basin/spell
# あつあつタライを詠唱(625X)
# skill
scoreboard players operation @s ActivatedSkill = @s CurrentMode
scoreboard players operation @s MPConsumption = @s CurrentModeCost
# MP check
function skill:check_mp/
# act
scoreboard players operation _ ActivatedSkill = @s ActivatedSkill
execute if score _ ActivatedSkill matches 6250..6259 run function skill:job/summoner/heat_basin/cast
