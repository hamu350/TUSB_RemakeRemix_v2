#> mob_manager:gimmic/skill/warp/
# ワープだけのスキル

execute at @p[tag=!Spectator,distance=..32] run title @a[distance=..32] actionbar [{"selector":"@s"}," はワープした！"]
execute at @p[tag=!Spectator,distance=..32] run tp @s ~ ~1 ~
