#> skill:job/summoner/tesla_flare/tp

# 演出
playsound minecraft:entity.enderman.teleport master @a[distance=..24] ~ ~ ~ 2 2 0
particle portal ~ ~1 ~ 0.1 0.5 0.1 0.001 30 force @a[distance=..24]

# TP
tp @s ~ ~ ~

# クリーパー
function skill:job/summoner/tesla_flare/summon
