#> skill:job/knight/phalanx/loop
#
# 
#
# @within function skill:job/knight/phalanx/apply

# デクリメント
execute as @a[scores={Phalanx=1..}] run scoreboard players remove @s Phalanx 1

# 0で消去
execute as @a[scores={Phalanx=..0}] run attribute @s minecraft:generic.armor modifier remove 0-0-c2-0-1
execute as @a[scores={Phalanx=..0}] run scoreboard players reset @s Phalanx

# ファランクスの人がいるならループ
execute if entity @a[scores={Phalanx=1..}] run schedule function skill:job/knight/phalanx/loop 1s
