#> skill:job/white_mage/raise/
# レイズを発動させる(405X)


me はレイズを唱えた。
tag @s add ReRaise
tellraw @s {"text":"リレイズの効果がかかった。","color":"green","hoverEvent":{"action":"show_text","value":"死亡時にレイズの効果を得る。"}}

execute as @a[distance=..10,scores={HP=..0}] at @s run function skill:job/white_mage/raise/apply
