#> skill:job/knight/nagi_harai/hit
# 薙ぎ払いを発動(121X)


###
scoreboard players operation @s ActivatedSkill = @s CurrentMode
scoreboard players operation @s MPConsumption = @s CurrentModeCost
### MPチェック
function skill:check_mp/

scoreboard players operation _ ActivatedSkill = @s ActivatedSkill
execute if score _ ActivatedSkill matches 1210..1219 as @e[distance=..5,type=#lib:mob,tag=Enemy,nbt={HurtTime:10s}] at @s run function skill:job/knight/nagi_harai/apply
