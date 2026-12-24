#> skill:job/summoner/catastrophe/summon

# kill & summon
kill @e[tag=Catastrophe,type=minecraft:creeper]
execute as @s at @e[type=#lib:mob,distance=..30,limit=1,sort=nearest] run summon creeper ~ ~ ~ {Tags:["CooldownRequired","TypeChecked","Catastrophe"],powered:1b,PortalCooldown:220,ExplosionRadius:0,Fuse:20,NoAI:1b,Silent:1b,Glowing:1b,Team:"FriendlyTeam",Invulnerable:1b,ActiveEffects:[{Id:14,Amplifier:127,Duration:20000,ShowParticles:0b}]}
schedule function skill:job/summoner/catastrophe/hit 1t
