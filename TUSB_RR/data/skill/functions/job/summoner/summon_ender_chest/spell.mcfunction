#> skill:job/summoner/summon_ender_chest/spell
# エンダーチェストを召喚(628X)


###
    scoreboard players operation @s ActivatedSkill = @s CurrentMode
    scoreboard players operation @s MPConsumption = @s CurrentModeCost
### MPチェック
    function skill:check_mp/

# 使えるかチェック
    function skill:job/summoner/summon_ender_chest/check

scoreboard players operation _ ActivatedSkill = @s ActivatedSkill
execute if score _ ActivatedSkill matches 6280..6289 run function skill:job/summoner/summon_ender_chest/cast
