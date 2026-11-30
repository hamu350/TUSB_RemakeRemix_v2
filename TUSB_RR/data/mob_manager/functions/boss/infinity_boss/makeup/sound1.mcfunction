#> mob_manager:boss/newstar_king/makeup/sound
#
#> 音と暗闇付けます
#> 最初の演出
#

#> sound
stopsound @a[distance=..32] hostile minecraft:block.portal.travel
playsound minecraft:block.portal.travel hostile @a[distance=..32] ~ ~ ~ 0.35 0

effect give @a[distance=..32] darkness 10 127 true
effect give @a[distance=..32] blindness 10 127 true