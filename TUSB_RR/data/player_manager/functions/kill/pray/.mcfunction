#> player_manager:kill/pray/
# お祈り(最終手段)


tellraw @a [{"selector":"@s"},{"text":"は祈りをささげた…!?","color":"dark_red","bold":true}]

scoreboard players set @s MP 0
execute positioned -64 15.0625 30 in minecraft:overworld run spawnpoint @s ~ ~ ~
kill @s
scoreboard players set @s kill 0
