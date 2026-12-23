#> debug:mode
#
# 

execute store result storage debug: Debug.Mode short 1 run data get storage debug: Debug.Mode -1
execute if data storage debug: Debug{Mode:-1s} run function debug:tick/
tellraw @a {"translate": "> Mode: %s","with": [{"storage": "debug:","nbt": "Debug.Mode"}]}

execute if data storage debug: Debug{Mode:-1s} run gamerule reducedDebugInfo false
execute if data storage debug: Debug{Mode:1s} run gamerule reducedDebugInfo true

execute if data storage debug: Debug{Mode:-1s} run gamerule sendCommandFeedback true
execute if data storage debug: Debug{Mode:1s} run gamerule sendCommandFeedback false

execute if data storage debug: Debug{Mode:-1s} run data modify storage remake_remix: skill_liberation set value 1b
execute if data storage debug: Debug{Mode:1s} run data modify storage remake_remix: skill_liberation set value 0b

execute as @a run function skill:init_table/
