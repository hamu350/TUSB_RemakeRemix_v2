#> skill:job/knight/waltz/summon

execute at @s run summon armor_stand ~ ~ ~ {Tags:[waltz,CooldownRequired],PortalCooldown:80,Marker:true,Invisible:true,Invulnerable:true,Small:true,NoGravity:true,NoBasePlate:true}
schedule function skill:job/knight/waltz/hit 10t
