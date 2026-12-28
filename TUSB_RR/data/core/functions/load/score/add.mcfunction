#> core:load/score/add
#
# 
#
# @within function core:load/once

# TUSBスコア
    scoreboard objectives add Settings dummy "設定"
    ### スポナー用score
    scoreboard objectives add SpawnerId dummy "スポナーId"
    scoreboard objectives add SpawnerUpdate dummy "スポナーのアップデート"

    ### mob用score
    scoreboard objectives add MobId dummy "Mobの識別子"

    ### 村人用score
    scoreboard objectives add VillagerId dummy "村人の識別子"
    scoreboard objectives add VillagerUpdate dummy "村人のアップデート"

    ### Global
    scoreboard objectives add Global dummy
    scoreboard objectives add TUSB dummy

    ### プレイヤー基礎
    scoreboard objectives add LeaveGame minecraft.custom:minecraft.leave_game
    scoreboard objectives add HP dummy
    scoreboard objectives add HPChanging health "HP変化フラグ"
    scoreboard objectives add Food dummy
    scoreboard objectives add FoodChanging food "満腹度変化フラグ"
    scoreboard objectives add Hunger dummy "空腹減少量"
    scoreboard objectives add Armor armor "アーマーポイント"
    scoreboard objectives add HPMax dummy "最大HP"
    scoreboard objectives add FoodMax dummy "最大満腹量"

    scoreboard objectives add HealCount dummy "HP回復量"
    ## なくせるかも？
    scoreboard objectives add EventRank dummy "イベントランク"

    scoreboard objectives add TutorialRead dummy "チュートリアル読んだフラグ"
    scoreboard objectives add TutorialReading dummy "チュートリアル読んでるフラグ"
    scoreboard objectives add Drop minecraft.custom:minecraft.drop

    ### MP
    scoreboard objectives add MP dummy "MP"
    scoreboard objectives add MPMax dummy "最大MP"
    scoreboard objectives add MPMaxFlag dummy "MP回復済フラグ"
    ### MP回復タイミング
    scoreboard objectives add CoolTickSpan dummy "クールティックスパン"
    scoreboard objectives add CoolTickCounter minecraft.custom:time_since_death
    scoreboard objectives add MPIncrement dummy "MP定期回復量"
    scoreboard objectives add MPConsumption dummy "MP消費量"

    ### 乱数
    scoreboard objectives add Random dummy "乱数"
    scoreboard objectives add RndMWC dummy "lag1MWC乱数X"
    scoreboard objectives add RndMWCCarry dummy "lag1MWC乱数キャリー"

    ### ディメンション
    scoreboard objectives add USBDimension dummy
    scoreboard objectives add AreaChangeFlag dummy
    scoreboard objectives add EnderChestOpened minecraft.custom:minecraft.open_enderchest

    ### ジョブ
    scoreboard objectives add Job dummy "職業"
    scoreboard objectives add TradedVillager minecraft.custom:minecraft.traded_with_villager
    scoreboard objectives add PickupPaper minecraft.picked_up:minecraft.paper

    ### 経験値
    scoreboard objectives add NextExp dummy "必要経験値"
    scoreboard objectives add ExpToLevel dummy "次のレベルアップまでの経験値"
    scoreboard objectives add TotalXp dummy
    scoreboard players set $Global TotalXp 0

    ### 各ジョブのレベルと残り経験値
    scoreboard objectives add Level dummy "レベル"

    ### 即時スキル(すぐ効果がでるスキル)
    scoreboard objectives add InstantSkillA dummy "即時スキルA"
    scoreboard objectives add InstantCostA dummy "即時スキルAコスト"
    scoreboard objectives add InstantChangeA trigger "即時スキルA変更フラグ"
    scoreboard objectives add InstantSkillB dummy "即時スキルB"
    scoreboard objectives add InstantCostB dummy "即時スキルBコスト"
    scoreboard objectives add InstantChangeB trigger "即時スキルB変更フラグ"

    ### モードスキル(何かをすると効果がでるモードに変えるスキル)
    scoreboard objectives add ModeSkillA dummy "モードスキルA"
    scoreboard objectives add ModeCostA dummy "モードスキルAコスト"
    scoreboard objectives add ModeChangeA trigger "モードスキルA変更フラグ"
    scoreboard objectives add ModeSkillB dummy "モードスキルB"
    scoreboard objectives add ModeCostB dummy "モードスキルBコスト"
    scoreboard objectives add ModeChangeB trigger "モードスキルB変更フラグ"
    scoreboard objectives add CurrentMode dummy "選択中のモードスキル"
    scoreboard objectives add CurrentModeCost dummy "選択中モードスキルコスト"
    scoreboard objectives add ModeState dummy "モード状態"

    ### スキル全般
    scoreboard objectives add ActivatedSkill dummy "発動スキル"
    scoreboard objectives add ChangeSkill dummy "変更先スキル"
    scoreboard objectives add ShowSkill dummy "表示スキル"
    scoreboard objectives add MPCost dummy "スキル消費MP"

    ### リスポーン地点変更検知用
    scoreboard objectives add SpawnX dummy
    scoreboard objectives add SpawnY dummy
    scoreboard objectives add SpawnZ dummy

    ### 村人会話 => advancements
    scoreboard objectives add PastorFlag trigger "牧師会話フラグ"
    scoreboard objectives add AgentFlag trigger "エージェント会話フラグ"
    scoreboard objectives add AugurFlag trigger "占い師会話フラグ"
    scoreboard objectives add AgentWarpCost dummy "エージェント利用価格"

    ### 一般
    scoreboard objectives add kill trigger "個人killフラグ"

    ### 達成率
    scoreboard objectives add UseEnderEye minecraft.used:minecraft.ender_eye

    ### 眠ると回復するやつに使ってる？
    scoreboard objectives add SleepInBed minecraft.custom:minecraft.sleep_in_bed

    ### ネザーの火山大爆発
    scoreboard objectives add MineNetherrack minecraft.mined:minecraft.netherrack

    scoreboard objectives add ItemCount dummy "特定アイテム数"

    ### 花火の消費
    scoreboard objectives add UseFireworkRocket minecraft.used:minecraft.firework_rocket

    ### 予感
    scoreboard objectives add ChooseEvent dummy "予感分岐"
    scoreboard objectives add Freshness dummy "誘導羊鮮度"

    ## モンスターがスキルを使うタイミングとか種類のやつ
    scoreboard objectives add MobCastTime dummy "敵キャストタイム"
    scoreboard objectives add AbyssSeduce dummy "アビスセデュース"

    ## トカルト
    scoreboard objectives add UseChorus minecraft.used:minecraft.chorus_fruit

    ## しんだときの処理をするためのトリガー
    scoreboard objectives add Deaths minecraft.custom:minecraft.deaths

    ### スキル発動条件
    scoreboard objectives add UseBow minecraft.used:minecraft.bow
    scoreboard objectives add UseSnowball minecraft.used:minecraft.snowball
    scoreboard objectives add UseCarrotStick minecraft.used:minecraft.carrot_on_a_stick
    scoreboard objectives add UseFungusStick minecraft.used:minecraft.warped_fungus_on_a_stick
    scoreboard objectives add DamageDealt minecraft.custom:minecraft.damage_dealt
    scoreboard objectives add DamageDealtAbsorbed minecraft.custom:minecraft.damage_dealt_absorbed
    scoreboard objectives add DamageDealtResisted minecraft.custom:minecraft.damage_dealt_resisted

    ### 実際のダメージ
    scoreboard objectives add DamageTaken minecraft.custom:minecraft.damage_taken
    ### 軽減したダメージ
    scoreboard objectives add DamageResisted minecraft.custom:minecraft.damage_resisted
    ### 吸収したダメージ
    scoreboard objectives add DamageAbsorbed minecraft.custom:minecraft.damage_absorbed

    ### 真空斬り用のスニーク時間検知
    scoreboard objectives add ShinkuGiri minecraft.custom:minecraft.sneak_time
    ### 跳躍用スニーク時間検知
    scoreboard objectives add SneakTime minecraft.custom:minecraft.sneak_time
    scoreboard objectives add Jump minecraft.custom:minecraft.jump

    scoreboard objectives add WalkOneCm minecraft.custom:minecraft.walk_one_cm
    scoreboard objectives add CrouchOneCm minecraft.custom:minecraft.crouch_one_cm
    scoreboard objectives add SprintOneCm minecraft.custom:minecraft.sprint_one_cm

    ### スキル状態管理
    scoreboard objectives add IronWill dummy "ノックバック軽減機会ポイント"
    scoreboard objectives add NinjaTime dummy "連舞・跳躍効果時間"
    scoreboard objectives add Tsuremai dummy "連舞レベル"
    scoreboard objectives add Choyaku dummy "跳躍レベル"
    scoreboard objectives add seiyou dummy "靖妖レベル"
    scoreboard objectives add Syungoku dummy "瞬獄殺レベル"
    scoreboard objectives add KasapLevel dummy "ルカナンレベル"
    scoreboard objectives add KasapTimer dummy "ルカナンタイマー"
    scoreboard objectives add Kazakiri dummy "風切効果時間"
    scoreboard objectives add petto dummy "ペットの数"
    scoreboard objectives add mazikaru dummy "敵の数"

    scoreboard objectives add CandleTimer dummy "キャンドル設置タイマー"
    scoreboard objectives add EnAspir dummy "エンアスピルレベル"
    scoreboard objectives add ManaRefresh dummy "MP回復量上昇時間"
    scoreboard objectives add ReturnTimer dummy "ルーラ発動時刻"
    scoreboard objectives add WindWall dummy "ウィンドウォール効果時間"

    scoreboard objectives add Doom dummy "死の宣告カウント"
    scoreboard objectives add DoomSecond dummy "死の宣告進行秒管理"

    scoreboard objectives add RemainTimer dummy "持続時間"

    ### スキル同期管理
    scoreboard objectives add RadarVision dummy "レーダーヴィジョン効果時間"

    ### スキル判定
    scoreboard objectives add ProjectileSkill dummy "投擲物に付与したスキルとレベル"
    scoreboard objectives add PotentialSkill dummy "Mobに発動する可能性のあるスキル"

# TLEスコア
    # 印判用代入スコア
        scoreboard objectives add TUSB_sub dummy

    # クロスボウ検知
        scoreboard objectives add UseCrossBow minecraft.used:minecraft.crossbow

    # 実績用スコア
        scoreboard objectives add ConquerIsland dummy

    # メニュートリガースコア
        scoreboard objectives add _ dummy {"text":"一時変数"}
        scoreboard objectives add ShowMenu trigger {"text": "メニュー表示"}
        scoreboard objectives add ChangeSkillSet trigger {"text": "スキル変更表示"}
        scoreboard objectives add SkillSetting trigger {"text": "スキル設定表示"}
        scoreboard objectives add SneakingTime minecraft.custom:sneak_time {"text":"スニーク時間"}
        scoreboard objectives add SneakFrequency dummy {"text":"スニーク頻度"}

    # 新星様スキル
        scoreboard objectives add Blackhole dummy

# RR追加
    # スキル
        scoreboard objectives add Phalanx dummy

    # ライブラリ用
        scoreboard objectives add Temporary dummy
        scoreboard objectives add Const dummy

    # 死亡検知用スコア
        scoreboard objectives add DeathCount deathCount
    
    # 最後にエンダーチェストを開けたディメンション
       scoreboard objectives add EnderChest.Dimension dummy

    # スキルアイテム
        scoreboard objectives add ActivatedItem dummy

    # ハードコアモード
        scoreboard objectives add HC.Mode trigger

    # inf_boss
        scoreboard objectives add MakeupTick.B dummy
        scoreboard objectives add InfinityBoss.Reward dummy

    # gamemaster
        scoreboard objectives add GM.CountDown dummy
        scoreboard objectives add GMA dummy
        scoreboard objectives add GM.2_HP dummy
        scoreboard objectives add GM.2_MP dummy
        scoreboard objectives add GameMaster.Reward dummy
        scoreboard objectives add MakeupTick.C dummy
        scoreboard objectives add UNO dummy

    # mob skill
        scoreboard objectives add MadfatherSlashCounter dummy
    
    # 生存tick
        scoreboard objectives add LiveTime dummy

    # トカルト無効score
        scoreboard objectives add TocultInvalid dummy

    # 煉獄マグマ無効score
        scoreboard objectives add PurgatoryInvalid dummy

    # ワールド進行度
        scoreboard objectives add Progress dummy
