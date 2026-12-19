#> world_manager:warp/overworld/gullivers_land/master
#
# ガリバーランドの万能解結晶
#
# @within function world_manager:warp/overworld/

summon minecraft:item ~ ~0.1 ~ {Item:{id:"minecraft:armor_stand",Count:1b,tag:{EntityTag:{id:"minecraft:armor_stand",Tags:[SignStand,MasterSealBreaker,TypeChecked]},Invisible:true,Invulnerable:true,NoGravity:true,display:{Lore:['"§4ﾚｯﾄﾞｽﾄｰﾝﾌﾞﾛｯｸ§fに貼り付けて起動すると"','"§6§lAdv.ｴﾘｱ§fの§l§c色§9付§eき§fガラスで覆われている"','"§f封印を解除する事ができる。"'],Name:'"§f§l万能解結晶の印板"'},CanPlaceOn:["minecraft:redstone_block"],Enchantments:[{}],RepairCost:1000000000}},PickupDelay:10s,Tags:[SealBreakerItem]}

playsound minecraft:block.glass.break master @a[distance=..16] ~ ~3 ~ 10 1.5 1
particle minecraft:block minecraft:white_stained_glass ~ ~4 ~ 1 0.1 1 0.7 300 force @a[distance=..16]
