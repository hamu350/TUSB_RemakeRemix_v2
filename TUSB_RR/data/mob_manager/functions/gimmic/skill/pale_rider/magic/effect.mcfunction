#> mob_manager:gimmic/skill/pale_rider/magic/effect
# ペイルライダーのスキル

# 軽減不可の最大体力の1/2
  # 引数を設定
    data modify storage score_damage: Argument set value {EPF:0,BypassArmor:true,BypassResistance:true,DeathCause:'[{"translate":"%1$sは%2$sによって%3$sしまった。","with":[{"selector":"@s"},{"selector":"@e[tag=PaleRider,sort=nearest,limit=1]"},{"translate":"命を刈り取られて","color":"#f73626","bold":true}]}]'}
    execute store result storage score_damage: Argument.Damage float 0.5 run attribute @s minecraft:generic.max_health get
  # 演出
    title @s actionbar [{"selector":"@s","color": "green","bold": true}," にペストクロップが的中した！"]
  # 対象を実行者にしてfunctionを実行
    function score_damage:api/attack
  # 引数を明示的にリセット
    data remove storage score_damage: Argument
