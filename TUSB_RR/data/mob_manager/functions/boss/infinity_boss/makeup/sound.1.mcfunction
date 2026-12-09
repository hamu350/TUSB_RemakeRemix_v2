#> mob_manager:boss/newstar_king/makeup/sound.1
#
#

# sound
stopsound @s hostile minecraft:block.portal.travel
playsound minecraft:block.portal.travel hostile @s ~ ~ ~ 0.35 0

effect give @s darkness 10 0 true
effect give @s blindness 9 0 true

tellraw @s [{"translate":"強大な力を持つ何かが迫ってくるのを感じる。","color":"#ff0000","bold":true,"obfuscated":false}]
