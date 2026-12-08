
# Restore the original quaternion (same physical orientation)
execute as @e[tag=coin_active,limit=1] run data merge entity @s {start_interpolation:-1,transformation:{left_rotation:[0.7071068f,0.0f,0.0f,0.7071068f]}}

# 50/50 random selection
execute store result score #roll coin run random value 1..2

# Result 1: Display A (PEARL)
execute if score #roll coin matches 2 run tag @e[tag=coin_active] remove coin_active
execute if score #roll coin matches 2 run tag @e[tag=coin_a] add coin_active
execute if score #roll coin matches 2 run data merge entity f2fdb194-f576-42c5-83f4-509829ccd2ae {start_interpolation:-1,transformation:{scale:[1.0f,1.0f,1.0f]}}
execute if score #roll coin matches 2 run data merge entity a735855d-aa2b-4d4c-933f-309ff5257e49 {start_interpolation:-1,transformation:{scale:[0.0f,0.0f,0.0f]}}

# Result 2: Display B (EYE)
execute if score #roll coin matches 1 run tag @e[tag=coin_active] remove coin_active
execute if score #roll coin matches 1 run tag @e[tag=coin_b] add coin_active
execute if score #roll coin matches 1 run data merge entity a735855d-aa2b-4d4c-933f-309ff5257e49 {start_interpolation:-1,transformation:{scale:[1.0f,1.0f,1.0f]}}
execute if score #roll coin matches 1 run data merge entity f2fdb194-f576-42c5-83f4-509829ccd2ae {start_interpolation:-1,transformation:{scale:[0.0f,0.0f,0.0f]}}

# Check prediction
execute if score #prediction coin = #roll coin run scoreboard players add #streak coin 1
execute unless score #prediction coin = #roll coin run scoreboard players set #streak coin 0

# Double money when prediction is correct
execute if score #prediction coin = #roll coin run scoreboard players operation #money coin *= #money_multiplier coin

# Reset money when prediction is wrong
execute unless score #prediction coin = #roll coin run scoreboard players set #money coin 1

# Check for new highest streak
execute if score #streak coin > #best_streak coin run title @a title {"text":"NEW HIGHEST STREAK!","color":"gold","bold":true}
execute if score #streak coin > #best_streak coin run title @a subtitle [{"text":"Streak: ","color":"yellow"},{"score":{"name":"#streak","objective":"coin"},"color":"green","bold":true}]

# Save new record
execute if score #streak coin > #best_streak coin run scoreboard players operation #best_streak coin = #streak coin

# Update streak display
data merge entity 68c5ec29-00e0-4b0a-b664-1d1be88fa036 {text:{"score":{"name":"#streak","objective":"coin"}}}

# Update cash display
data merge entity 8816861c-5248-4874-9c03-571c16f58357 {text:[{"score":{"name":"#money","objective":"coin"},"color":"dark_purple"},{"text":"$","color":"dark_purple"}]}

execute as @p run function rank:aimtrainer
execute as @p run function rank:bridge
execute as @p run function rank:crafting
execute as @p run function rank:endfight
execute as @p run function rank:fastrun
execute as @p run function rank:gambling
execute as @p run function rank:hotkey
execute as @p run function rank:memorization
execute as @p run function rank:parkour
execute as @p run function rank:portal
execute as @p run function rank:pvpbot
execute as @p run function rank:witherfight

# Allow another flip
scoreboard players set #busy coin 0