#> skill:job/summoner/tesla_flare/summon

# summon
execute at @s run summon creeper ~ ~1 ~ {NoGravity:1b,powered:1b,ignited:1b,ExplosionRadius:0b,Fuse:30s,Invulnerable:1b,NoAI:1b,Silent:1b,ActiveEffects:[{Id:14b,Amplifier:127b,Duration:200000,ShowParticles:0b}]}

# ダメージ
data modify storage score_damage: Argument set value {Damage:200.00,DamageType:"Blast"}
execute as @e[type=#lib:mob,distance=..0.1] at @s run function score_damage:api/attack
data remove storage score_damage: Argument
