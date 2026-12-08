#> skill:job/summoner/summon_obsidian/spell
# 黒曜石を召喚(626X)


###
scoreboard players operation @s ActivatedSkill = @s CurrentMode
scoreboard players operation @s MPConsumption = @s CurrentModeCost
### MPチェック
function skill:check_mp/

scoreboard players operation _ ActivatedSkill = @s ActivatedSkill
execute if score _ ActivatedSkill matches 6260..6269 run function skill:job/summoner/summon_obsidian/cast
