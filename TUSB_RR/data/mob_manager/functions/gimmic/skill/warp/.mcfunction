#> mob_manager:gimmic/skill/warp/
# ワープだけのスキル


execute at @p[gamemode=!spectator,distance=..32] run title @a[distance=..32] actionbar [{"selector":"@s"}," はワープした！"]
execute at @p[gamemode=!spectator,distance=..32] run tp @s ~ ~1 ~
