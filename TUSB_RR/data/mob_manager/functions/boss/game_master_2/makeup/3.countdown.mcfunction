#> mob_manager:boss/game_master/makeup/3.countdown
#
#

# title
    title @s times 0 20 0
    title @s title [{"storage":"remake_remix:","nbt":"boss.game_master.CountDown","color":"#ff0000","bold":true}]
    execute store result storage remake_remix: boss.game_master.CountDown int 0.99999 run data get storage remake_remix: boss.game_master.CountDown

# vfx
    playsound minecraft:block.conduit.deactivate hostile @s ~ ~ ~ 0.5 0.15
    playsound minecraft:entity.elder_guardian.curse hostile @s ~ ~ ~ 0.25 1.5
    playsound minecraft:item.shield.break hostile @s ~ ~ ~ 0.25 0
