#> skill:job/summoner/blast_basin/spell
# きらきらタライを詠唱(629X)
# skill
scoreboard players operation @s ActivatedSkill = @s CurrentMode
scoreboard players operation @s MPConsumption = @s CurrentModeCost
# MP check
function skill:check_mp/
# act
scoreboard players operation _ ActivatedSkill = @s ActivatedSkill
execute if score _ ActivatedSkill matches 6290..6299 run function skill:job/summoner/blast_basin/cast
