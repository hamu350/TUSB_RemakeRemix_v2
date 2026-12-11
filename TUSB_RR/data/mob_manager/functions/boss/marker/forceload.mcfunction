#> mob_manager:boss/marker/forceload
#
# 
#
# @within function core:load/once

execute in overworld run forceload add -3000 0 -3000 0
schedule function mob_manager:boss/marker/summon 1t
