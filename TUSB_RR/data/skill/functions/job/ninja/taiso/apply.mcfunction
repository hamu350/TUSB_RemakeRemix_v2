#> skill:job/ninja/taiso/apply

# summon
execute at @e[distance=..20,type=#lib:mob,tag=Enemy,sort=nearest,limit=1] run summon minecraft:armor_stand ~ ~ ~ {Tags:[Taiso,CooldownRequired],PortalCooldown:220,Marker:true,Invisible:true,Invulnerable:true}

# 演出
playsound item.trident.thunder master @a[distance=..16] ~ ~ ~ 1 2 0
execute at @e[tag=Taiso] run particle minecraft:witch ~ ~1 ~ 0.5 0.3 0.5 0 1 force @a

# loop start
execute as @e[tag=Taiso] run schedule function skill:job/ninja/taiso/player 10t
