#> world_manager:dimension/purgatory/boss/left_beam/blast
# 左目からのビームの爆発


execute as @e[tag=LeftEyeBlast] at @s positioned ~ ~3.5 ~ run summon minecraft:creeper ~ ~ ~ {Fuse:0s,ExplosionRadius:5b,Invulnerable:true,DeathTime:19s,CustomName:'"ドラゴンゲイズ"'}
gamerule mobGriefing false
