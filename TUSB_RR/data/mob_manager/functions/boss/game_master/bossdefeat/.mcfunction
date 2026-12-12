#> mob_manager:boss/game_master/bossdefeat/
# ボスが敗北した時実行

execute at @e[limit=1,tag=GMend] run playsound minecraft:entity.ender_dragon.death hostile @a[distance=..60] ~ ~ ~ 0.5 1 0.5

execute as @e[limit=1,tag=GMend] at @s run me こんなものが出てくるなんて...チートとしか思えないな...

# 勝利宣言
tellraw @a {"text":"*§0kk§r§4GameMaster§0§kk§rは討伐された！"}

schedule clear mob_manager:boss/game_master/bosswin/end

forceload add -2950 -71 -3000 -11

schedule function mob_manager:boss/game_master/reset 2t

# 報酬配置
function mob_manager:boss/game_master/bossdefeat/reward

# 討伐回数を加算
scoreboard players add GameMasterDefeated _ 1

# 一回目撃破
# 「...これは正夢か逆夢なのか、もう分からないな。」
# 二回目撃破
# 「...私は永遠に夢を見れるのだろうか。」
# 三回目撃破
# 「...この体と顔は何回目の物だったかな、もう昔の姿も分からないな。」
# 四回目第一形態撃破
# 「…おはよう。長い夢だったな」
# 四回目第二形態撃破
# 「...次はいい夢を見れると良いな...」
# 何年もの間、空間に閉じ込められ、何かでるかわからない魔法”パルプンテ”を使用し続けて、自身の見た目や記憶まで変わる代償をまで支払って、空間から逃れるようとしたが、何もかも消えた彼には人を悪夢の様に残虐に扱う愉悦しか残らなくなり、性格も悪辣になってしまった。しかし、彼の頭の片隅にはいつかこんな夢ではなく、いい夢をみたいという希望が微かに残っている。
