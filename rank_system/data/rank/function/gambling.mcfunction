# Read personal best streak
scoreboard players operation #rank_streak coin = #best_streak coin

# UNRANKED (0 streak)
execute if score #rank_streak coin matches ..0 run data modify entity @e[type=minecraft:text_display,tag=gambling_rank_display,limit=1] text set value {"text":"UNRANKED","color":"gray","bold":true}
execute if score #rank_streak coin matches ..0 run data modify entity @e[type=minecraft:text_display,tag=gambling_rank_display_2,limit=1] text set value {"text":"UNRANKED","color":"gray","bold":true}

# F (1 streak)
execute if score #rank_streak coin matches 1 run data modify entity @e[type=minecraft:text_display,tag=gambling_rank_display,limit=1] text set value {"text":"F","color":"red","bold":true}
execute if score #rank_streak coin matches 1 run data modify entity @e[type=minecraft:text_display,tag=gambling_rank_display_2,limit=1] text set value {"text":"F","color":"red","bold":true}

# D (2 streak)
execute if score #rank_streak coin matches 2 run data modify entity @e[type=minecraft:text_display,tag=gambling_rank_display,limit=1] text set value {"text":"D","color":"gold","bold":true}
execute if score #rank_streak coin matches 2 run data modify entity @e[type=minecraft:text_display,tag=gambling_rank_display_2,limit=1] text set value {"text":"D","color":"gold","bold":true}

# C (3 streak)
execute if score #rank_streak coin matches 3 run data modify entity @e[type=minecraft:text_display,tag=gambling_rank_display,limit=1] text set value {"text":"C","color":"yellow","bold":true}
execute if score #rank_streak coin matches 3 run data modify entity @e[type=minecraft:text_display,tag=gambling_rank_display_2,limit=1] text set value {"text":"C","color":"yellow","bold":true}

# B (4 streak)
execute if score #rank_streak coin matches 4 run data modify entity @e[type=minecraft:text_display,tag=gambling_rank_display,limit=1] text set value {"text":"B","color":"aqua","bold":true}
execute if score #rank_streak coin matches 4 run data modify entity @e[type=minecraft:text_display,tag=gambling_rank_display_2,limit=1] text set value {"text":"B","color":"aqua","bold":true}

# A (5 streak)
execute if score #rank_streak coin matches 5 run data modify entity @e[type=minecraft:text_display,tag=gambling_rank_display,limit=1] text set value {"text":"A","color":"green","bold":true}
execute if score #rank_streak coin matches 5 run data modify entity @e[type=minecraft:text_display,tag=gambling_rank_display_2,limit=1] text set value {"text":"A","color":"green","bold":true}

# S (6 streak)
execute if score #rank_streak coin matches 6 run data modify entity @e[type=minecraft:text_display,tag=gambling_rank_display,limit=1] text set value {"text":"S","color":"dark_green","bold":true}
execute if score #rank_streak coin matches 6 run data modify entity @e[type=minecraft:text_display,tag=gambling_rank_display_2,limit=1] text set value {"text":"S","color":"dark_green","bold":true}

# TAS (7+ streak)
execute if score #rank_streak coin matches 7.. run data modify entity @e[type=minecraft:text_display,tag=gambling_rank_display,limit=1] text set value {"text":"TAS","color":"dark_purple","bold":true}
execute if score #rank_streak coin matches 7.. run data modify entity @e[type=minecraft:text_display,tag=gambling_rank_display_2,limit=1] text set value {"text":"TAS","color":"dark_purple","bold":true}

# Scale: UNRANKED
execute if score #rank_streak coin matches 0 run data modify entity @e[type=minecraft:text_display,tag=gambling_rank_display,limit=1] transformation.scale set value [1.5f,1.5f,1.5f]
execute if score #rank_streak coin matches 0 run data modify entity @e[type=minecraft:text_display,tag=gambling_rank_display_2,limit=1] transformation.scale set value [1.6f,1.6f,1.6f]

# Scale: RANKED
execute if score #rank_streak coin matches 1.. run data modify entity @e[type=minecraft:text_display,tag=gambling_rank_display,limit=1] transformation.scale set value [3.0f,3.0f,3.0f]
execute if score #rank_streak coin matches 1.. run data modify entity @e[type=minecraft:text_display,tag=gambling_rank_display_2,limit=1] transformation.scale set value [5.0f,5.0f,5.0f]

# Scale: RANKED
execute if score #rank_streak coin matches 7.. run data modify entity @e[type=minecraft:text_display,tag=gambling_rank_display,limit=1] transformation.scale set value [2.5f,2.5f,2.5f]
execute if score #rank_streak coin matches 7.. run data modify entity @e[type=minecraft:text_display,tag=gambling_rank_display_2,limit=1] transformation.scale set value [3.0f,3.0f,3.0f]