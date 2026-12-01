#> asset:mob/0281.dancing_magic_sword/summon/1.trigger
# ↑このパスも変えてね

# asset:context {id:1}の部分を作るmobのidに変える(例(デイドラ):asset:context {id:10})
execute if data storage asset:context {id:281} run function asset:mob/0281.dancing_magic_sword/summon/2.summon
# functionの0000.exampleの変えたフォルダの名前にする(例:0010.deadra)
