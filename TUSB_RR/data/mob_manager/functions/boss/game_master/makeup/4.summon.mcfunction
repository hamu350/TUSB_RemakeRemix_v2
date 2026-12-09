#> mob_manager:boss/game_master/makeup/4.summon
#
# 

scoreboard players reset Count MakeupTick.C


# title
title @a[distance=..64] times 10 60 20
title @a[distance=..64] title {"text":"§0§k|||§r §4game master §0§k|||§r"}
title @a[distance=..64] subtitle {"text":"§4§k|||§r §o§0終わりなき遊戯§4§k|||§r §4","bold":true}

# vfx
execute positioned ~ ~1 ~ run function mob_manager:boss/game_master/makeup/vfx

# BossBar
    bossbar add minecraft:game_master {"text":"§0§k?§b§k?§0§k?§6§k?§0§k?§c§k?§0§k?§5§k?§0§k?§f§k?§0§k?§4§k?§0§k?"}
    bossbar set minecraft:game_master color red
    bossbar set minecraft:game_master style notched_10

# Summon
execute at @e[type=armor_stand,tag=Boss_Marker.C] positioned ~ ~2 ~ run function mob_manager:boss/game_master/makeup/5.spawn
