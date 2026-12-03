#> debug:mode
#
# 

execute store result storage debug: Debug.Mode short 1 run data get storage debug: Debug.Mode -1
execute if data storage debug: Debug{Mode:-1s} run function debug:tick/
tellraw @a {"translate": "> Mode: %s","with": [{"storage": "debug:","nbt": "Debug.Mode"}]}
