# Reset rank time
scoreboard players set #rank_time timer_work 0

# Read personal best (only if it exists)
execute if data storage skilltester:timers best.wither store result score #rank_time timer_work run data get storage skilltester:timers best.wither 1

# UNRANKED (missing time or 0)
execute unless data storage skilltester:timers best.wither run data modify entity @e[type=minecraft:text_display,tag=wither_fight_rank_display,limit=1] text set value {"text":"UNRANKED","color":"gray","bold":true}
execute unless data storage skilltester:timers best.wither run data modify entity @e[type=minecraft:text_display,tag=wither_fight_rank_display_2,limit=1] text set value {"text":"UNRANKED","color":"gray","bold":true}
execute if score #rank_time timer_work matches 0 run data modify entity @e[type=minecraft:text_display,tag=wither_fight_rank_display,limit=1] text set value {"text":"UNRANKED","color":"gray","bold":true}
execute if score #rank_time timer_work matches 0 run data modify entity @e[type=minecraft:text_display,tag=wither_fight_rank_display_2,limit=1] text set value {"text":"UNRANKED","color":"gray","bold":true}

# TAS (<500 ticks)
execute if score #rank_time timer_work matches 1..499 run data modify entity @e[type=minecraft:text_display,tag=wither_fight_rank_display,limit=1] text set value {"text":"TAS","color":"dark_purple","bold":true}
execute if score #rank_time timer_work matches 1..499 run data modify entity @e[type=minecraft:text_display,tag=wither_fight_rank_display_2,limit=1] text set value {"text":"TAS","color":"dark_purple","bold":true}

# S (500–599 ticks)
execute if score #rank_time timer_work matches 500..599 run data modify entity @e[type=minecraft:text_display,tag=wither_fight_rank_display,limit=1] text set value {"text":"S","color":"dark_green","bold":true}
execute if score #rank_time timer_work matches 500..599 run data modify entity @e[type=minecraft:text_display,tag=wither_fight_rank_display_2,limit=1] text set value {"text":"S","color":"dark_green","bold":true}

# A (600–699 ticks)
execute if score #rank_time timer_work matches 600..699 run data modify entity @e[type=minecraft:text_display,tag=wither_fight_rank_display,limit=1] text set value {"text":"A","color":"aqua","bold":true}
execute if score #rank_time timer_work matches 600..699 run data modify entity @e[type=minecraft:text_display,tag=wither_fight_rank_display_2,limit=1] text set value {"text":"A","color":"aqua","bold":true}

# B (700–799 ticks)
execute if score #rank_time timer_work matches 700..799 run data modify entity @e[type=minecraft:text_display,tag=wither_fight_rank_display,limit=1] text set value {"text":"B","color":"yellow","bold":true}
execute if score #rank_time timer_work matches 700..799 run data modify entity @e[type=minecraft:text_display,tag=wither_fight_rank_display_2,limit=1] text set value {"text":"B","color":"yellow","bold":true}

# D (800–999 ticks)
execute if score #rank_time timer_work matches 800..999 run data modify entity @e[type=minecraft:text_display,tag=wither_fight_rank_display,limit=1] text set value {"text":"D","color":"gold","bold":true}
execute if score #rank_time timer_work matches 800..999 run data modify entity @e[type=minecraft:text_display,tag=wither_fight_rank_display_2,limit=1] text set value {"text":"D","color":"gold","bold":true}

# F (1000+ ticks)
execute if score #rank_time timer_work matches 1000.. run data modify entity @e[type=minecraft:text_display,tag=wither_fight_rank_display,limit=1] text set value {"text":"F","color":"red","bold":true}
execute if score #rank_time timer_work matches 1000.. run data modify entity @e[type=minecraft:text_display,tag=wither_fight_rank_display_2,limit=1] text set value {"text":"F","color":"red","bold":true}

# Scale: UNRANKED
execute if score #rank_time timer_work matches 0 run data modify entity @e[type=minecraft:text_display,tag=wither_fight_rank_display,limit=1] transformation.scale set value [1.5f,1.5f,1.5f]
execute if score #rank_time timer_work matches 0 run data modify entity @e[type=minecraft:text_display,tag=wither_fight_rank_display_2,limit=1] transformation.scale set value [1.6f,1.6f,1.6f]

# Scale: RANKED
execute if score #rank_time timer_work matches 1.. run data modify entity @e[type=minecraft:text_display,tag=wither_fight_rank_display,limit=1] transformation.scale set value [3.0f,3.0f,3.0f]
execute if score #rank_time timer_work matches 1.. run data modify entity @e[type=minecraft:text_display,tag=wither_fight_rank_display_2,limit=1] transformation.scale set value [5.0f,5.0f,5.0f]

# Scale: RANKED
execute if score #rank_time timer_work matches 1..499 run data modify entity @e[type=minecraft:text_display,tag=wither_fight_rank_display,limit=1] transformation.scale set value [2.5f,2.5f,2.5f]
execute if score #rank_time timer_work matches 1..499 run data modify entity @e[type=minecraft:text_display,tag=wither_fight_rank_display_2,limit=1] transformation.scale set value [3.0f,3.0f,3.0f]