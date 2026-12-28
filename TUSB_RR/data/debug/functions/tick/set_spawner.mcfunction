#> debug:tick/set_spawner

function #oh_my_dat:please
execute store result score _ DebugId run data get storage debug:set_cart_spawner _.DebugId
execute as @a if score @s DebugId = _ DebugId run function #oh_my_dat:please
data remove storage debug:set_cart_spawner _.DebugId
data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].set_spawner set from storage debug:set_cart_spawner _.data
data remove storage debug:set_cart_spawner merge

execute as @a if score @s DebugId = _ DebugId at @s run function debug:set_cart_spawner/

data remove storage debug:set_cart_spawner DebugId
