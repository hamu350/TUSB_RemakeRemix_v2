#> skill:job/summoner/summon_obsidian/spell
# 黒曜石を召喚(626X)
# skill
scoreboard players operation @s ActivatedSkill = @s CurrentMode
scoreboard players operation @s MPConsumption = @s CurrentModeCost
# MP check
function skill:check_mp/
# act
scoreboard players operation _ ActivatedSkill = @s ActivatedSkill
execute if score _ ActivatedSkill matches 6260..6269 run function skill:job/summoner/summon_obsidian/cast
