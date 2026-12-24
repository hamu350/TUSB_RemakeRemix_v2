#> skill:job/summoner/tsuntsun/carrot/spell
# つんつん(ニンジン棒)を詠唱(624X)
# skill
scoreboard players operation @s ActivatedSkill = @s CurrentMode
scoreboard players operation @s MPConsumption = @s CurrentModeCost
# MP check
function skill:check_mp/
# act
scoreboard players operation _ ActivatedSkill = @s ActivatedSkill
execute if score _ ActivatedSkill matches 6240..6249 run function skill:job/summoner/tsuntsun/carrot/cast
