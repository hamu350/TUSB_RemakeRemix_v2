#> mob_manager:gimmic/skill/remix_rider/pale_rider_remix/hadesusu_nightmare/apply

# 軽減不可の最大体力の1/2 + 死の宣告
  # 引数を設定
    data modify storage score_damage: Argument set value {EPF:0,BypassArmor:true,BypassResistance:true,DeathCause:'[{"translate":"%1$sは%2$sによって%3$sしまった。","with":[{"selector":"@s"},{"selector":"@e[tag=PaleRider,sort=nearest,limit=1]"},{"translate":"命を刈り取られて","color":"#f73626","bold":true}]}]'}
    execute store result storage score_damage: Argument.Damage float 0.5 run attribute @s minecraft:generic.max_health get
    tag @s add Doom
  # 演出
    title @s actionbar [{"selector":"@s","color": "dark_green","bold": true}," にハデーススナイトメアが的中した！"]
  # 対象を実行者にしてfunctionを実行
    function score_damage:api/attack
  # 引数を明示的にリセット
    data remove storage score_damage: Argument
  