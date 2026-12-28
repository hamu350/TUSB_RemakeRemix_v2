#> core:load/once
# 設定のリセット

# スコア生成・定義
function core:load/score/add
function core:load/score/set

### 観光モード
scoreboard players set DeathCount Settings 0
### デバッグモード
scoreboard players set Debug Settings 0
### 祈り有効モード
# scoreboard players set Prayable Settings 0
### 地形破壊
scoreboard players set MobGriefing Settings 0
### 難易度
scoreboard players set Difficulty Settings 0
### 攻略対象最大数
scoreboard players set MaxPortalCount Settings 80

### チーム
team add FriendlyTeam
team modify FriendlyTeam color gold
team modify FriendlyTeam friendlyFire false
team modify FriendlyTeam seeFriendlyInvisibles true
team modify FriendlyTeam collisionRule never
team modify FriendlyTeam deathMessageVisibility always
team modify FriendlyTeam deathMessageVisibility always
team modify FriendlyTeam nametagVisibility always
team add Yellow
team modify Yellow color yellow
team modify Yellow collisionRule never
team add NoCollision
team modify NoCollision collisionRule never
# Boss
team add Boss
team modify Boss color red

### ゲームルール / ワールド設定
gamerule keepInventory true
gamerule logAdminCommands false
gamerule commandBlockOutput false
gamerule sendCommandFeedback false
gamerule reducedDebugInfo true
gamerule naturalRegeneration false
gamerule doEntityDrops true
gamerule doFireTick true
gamerule doMobLoot true
gamerule doMobSpawning true
gamerule doTileDrops true
gamerule doTraderSpawning false
gamerule doInsomnia false
gamerule doWardenSpawning true
gamerule doTraderSpawning true
gamerule randomTickSpeed 3
gamerule showDeathMessages true
gamerule spawnRadius 0
gamerule disableElytraMovementCheck true
gamerule mobGriefing false
difficulty hard
defaultgamemode adventure
worldborder center 0 0
worldborder set 7000

### setdisplay
scoreboard objectives setdisplay list Level
scoreboard objectives setdisplay sidebar MP
scoreboard objectives setdisplay belowName HP
scoreboard players reset * MP

### ワールド初期設定
time set 14000
weather rain 15
data modify storage tusb_remake: area_name set value {underworld:"???",cloudia:"???",table_mountain:"???",gullivers_land:"???",tocult_colde:"???"}
data modify storage tusb_remake: conquer.count set value {skyland:0,nether:0,end:0,underworld:0,cloudia:0,table_mountain:0,gullivers_land:0,tocult_colde:0}
data modify storage tusb_remake: nether_boss_count set value 1
data modify storage tusb_remake: nether_boss_clear set value false

### 最初は夜固定
gamerule doDaylightCycle false
data modify storage tusb_remake: settings set value {force_night:true}

### 観光モードoff
data modify storage tusb_remake: settings.is_sightseeing set value false

### 苗木を既に入手しているかどうか
data modify storage tusb_remake: settings.saplings set value {oak:false,birch:false,spruce:false,jungle:false,acacia:false,dark_oak:false}

### ワープポータル初期化しておく
data remove storage tusb_remake: portal

### ゲームが始まった時刻を記録しておく
execute store result storage tusb_remake: start_time int 1 run time query gametime

### スキルスロットのタイトルを設定
data modify storage tusb_remake: skill_slot_titles set value {instant:{a:'[{"text":"サポートアクション","color":"yellow"},{"text":"-ルビー-","color":"red"}]',b:'[{"text":"サポートアクション","color":"yellow"},{"text":"-サファイア-","color":"dark_aqua"}]'},mode:{a:'[{"text":"モードスキル","color":"yellow"},{"text":"-ルビー-","color":"red"}]',b:'[{"text":"モードスキル","color":"yellow"},{"text":"-サファイア-","color":"dark_aqua"}]'}}

# 500スキルフラグ
data modify storage tusb_remake: skill_liberation set value 0b

### スキルテーブルを初期化
function skill:init_table/

# 無限アイテムのデータ取得
function core:load/settings/container

# X回路地帯を常に読み込む
forceload add -1870 -69 -1923 -202

### ブロックに対する設定を予約
execute in minecraft:overworld run schedule function core:load/settings/block_settings 3s

# シュルカーボックス
execute in overworld run forceload add 3500 3500 3500 3500
execute in the_nether run forceload add 3500 3500 3500 3500
execute in the_end run forceload add 3500 3500 3500 3500
schedule function core:load/set_shulker_box 1t

# debug関連
function debug:load/

# ver設定
data modify storage tusb_remake: settings.version set value "2.0.0"
