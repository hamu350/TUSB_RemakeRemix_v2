#> debug:tick/

execute if data storage debug:set_cart_spawner _.DebugId run function debug:tick/set_spawner

execute if data storage debug:set_block_spawner _.DebugId run function debug:tick/set_block_spawner

# block_particle
    execute as @a[tag=Debug.BlockParticle] at @s align xyz positioned ~ ~-0.5 ~ run function debug:tick/block_particle
    execute as @a[tag=Debug.BlockParticle] at @s align xyz positioned ~ ~ ~ run function debug:tick/block_particle
    execute as @a[tag=Debug.BlockParticle] at @s align xyz positioned ~ ~0.5 ~ run function debug:tick/block_particle

# get_oh_my_dat
execute if data storage debug:get_oh_my_dat DebugId run function debug:tick/get_oh_my_dat

# tick spawner
execute at @a run function debug:tick/spawner

# ほぼ無敵化
execute as @a at @s run function debug:tick/invulnerable

execute if data storage debug: Debug{Mode:-1s} run schedule function debug:tick/ 1t
