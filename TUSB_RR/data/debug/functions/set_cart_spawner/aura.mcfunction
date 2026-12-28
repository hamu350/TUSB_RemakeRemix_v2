#> debug:set_cart_spawner/aura
tag @s remove this

# AECを召喚して、/rideで乗せます
    summon area_effect_cloud -1900.0 10.0 -100.0 {Radius:7.0f,Effects:[],Particle:"portal",Tags:["TypeChecked","SystemEntity","this","SpawnerCloud"],ReapplicationDelay:30,Duration:40,CustomName:'"新世代のスポナーオーラ"'}
    execute positioned -1900.0 10.0 -100.0 run ride @e[type=area_effect_cloud,tag=this,limit=1,distance=..5] mount @s

execute as @e[type=area_effect_cloud,tag=this] run tag @s remove this

tag @s add AuraSpawner
