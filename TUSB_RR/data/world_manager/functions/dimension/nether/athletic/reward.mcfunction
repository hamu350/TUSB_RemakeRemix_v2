#> world_manager:dimension/nether/athletic/reward
## 報酬部屋へのワープ


## チャンクロード
function core:load_chunk
execute if block ~ ~ ~ minecraft:air run clone ~ 132 ~ ~ 132 ~ ~ ~ ~ filtered minecraft:chest
tp @s -513 138 803 90 0
clear @s
