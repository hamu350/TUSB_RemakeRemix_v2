#> skill:job/summoner/summon_petit_black/spell
# ぷちブラックを召喚(630X)
# skill
scoreboard players operation @s ActivatedSkill = @s CurrentMode
scoreboard players operation @s MPConsumption = @s CurrentModeCost
# MP check
function skill:check_mp/
# act
scoreboard players operation _ ActivatedSkill = @s ActivatedSkill
execute if score _ ActivatedSkill matches 6300..6309 run function skill:job/summoner/summon_petit_black/cast
