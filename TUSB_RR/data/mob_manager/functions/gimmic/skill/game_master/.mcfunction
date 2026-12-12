#> mob_manager:gimmic/skill/game_master/
# game_masterスキル

# reset
    function mob_manager:gimmic/skill/game_master/reset

# スロット\
    # 表示
        function mob_manager:gimmic/skill/game_master/slot_game
    # 0-8の乱数を生成し、値に応じてスキル実行
        function mob_manager:gimmic/skill/game_master/roll
    # 確定したロールを保存
        scoreboard players operation GM.OldSlot Random = @s Random
    # 1:UNO
        execute if score @s Random matches 1 run schedule function mob_manager:gimmic/skill/game_master/1/ 3s
    # 2:CoinToss
        execute if score @s Random matches 2 run schedule function mob_manager:gimmic/skill/game_master/2/ 3s
    # 3:ハート＜３
        execute if score @s Random matches 3 run schedule function mob_manager:gimmic/skill/game_master/3/ 3s
    # 4:Four Of a Kind
        execute if score @s Random matches 4 run schedule function mob_manager:gimmic/skill/game_master/4/ 3s
    # 5:Five Bomber
        execute if score @s Random matches 5 run schedule function mob_manager:gimmic/skill/game_master/5/ 3s
    # 6:邪神
        execute if score @s Random matches 6 run schedule function mob_manager:gimmic/skill/game_master/6/ 3s
    # 7:Jackpot
        execute if score @s Random matches 7 run schedule function mob_manager:gimmic/skill/game_master/7/ 3s
    # 8:⑧
        execute if score @s Random matches 8 run schedule function mob_manager:gimmic/skill/game_master/8/ 3s
    # 9:九 面 幻 戯
        execute if score @s Random matches 9 run schedule function mob_manager:gimmic/skill/game_master/9/ 3s

# 強化ペイルライダースキル
    # 0-1の乱数を生成
        function api:random/update
        scoreboard players set _ TUSB 2
        scoreboard players operation @s Random %= _ TUSB
    # 真ペスクロ
        execute if score @s Random matches 0 run function mob_manager:gimmic/skill/game_master/pale_rider/magic
    # 強化死魔召喚
        execute if score @s Random matches 1 run function mob_manager:gimmic/skill/game_master/pale_rider/summon

# 強化深淵様スキル
    # 乱数を生成
        function api:random/update
        scoreboard players set _ TUSB 4
        scoreboard players operation @s Random %= _ TUSB
    # アビスセデゥース
        execute if score @s Random matches 0 run function mob_manager:gimmic/skill/game_master/shinen/abyss_seduce
    # アシッドスプレッド
        execute if score @s Random matches 1 run function mob_manager:gimmic/skill/game_master/shinen/acid_spread
    # ポリュート
        execute if score @s Random matches 2 run function mob_manager:gimmic/skill/game_master/shinen/pollute
    # リーンカーネイト
        execute if score @s Random matches 3 run function mob_manager:gimmic/skill/game_master/shinen/reincarnate

# テレポート
    function mob_manager:gimmic/skill/game_master/teleport

# ゲームモード変更
    # 乱数を生成
        function api:random/update
        scoreboard players set _ TUSB 3
        scoreboard players operation @s Random %= _ TUSB
    # 今のモードと同じなら変える
        execute if score @s Random matches 1 if entity @s[tag=GMC] run scoreboard players set @s Random 0
        execute if score @s Random matches 2 if entity @s[tag=GMSP] run scoreboard players set @s Random 0
    # サバイバルモード
        execute if score @s Random matches 0 run function mob_manager:gimmic/skill/game_master/su
    # クリエイティブモード
        execute if score @s Random matches 1 run function mob_manager:gimmic/skill/game_master/c
    # スペクテイターモード
        execute if score @s Random matches 2 run function mob_manager:gimmic/skill/game_master/sp
