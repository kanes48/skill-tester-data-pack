# Reset rank time
scoreboard players set #rank_time timer_work 0

# Copy the player's aim score
scoreboard players operation #rank_score timer_work = #best_score aim_data


# Default: UNRANKED
execute if score #rank_score timer_work matches 0 run data modify entity @e[type=minecraft:text_display,tag=aim_trainer_rank_display,limit=1] text set value {"text":"UNRANKED","color":"gray","bold":true}
execute if score #rank_score timer_work matches 0 run data modify entity @e[type=minecraft:text_display,tag=aim_trainer_rank_display_2,limit=1] text set value {"text":"UNRANKED","color":"gray","bold":true}

# TAS
execute if score #rank_score timer_work matches 50.. run data modify entity @e[type=minecraft:text_display,tag=aim_trainer_rank_display,limit=1] text set value {"text":"TAS","color":"dark_purple","bold":true}
execute if score #rank_score timer_work matches 50.. run data modify entity @e[type=minecraft:text_display,tag=aim_trainer_rank_display_2,limit=1] text set value {"text":"TAS","color":"dark_purple","bold":true}

# S
execute if score #rank_score timer_work matches 45..49 run data modify entity @e[type=minecraft:text_display,tag=aim_trainer_rank_display,limit=1] text set value {"text":"S","color":"dark_green","bold":true}
execute if score #rank_score timer_work matches 45..49 run data modify entity @e[type=minecraft:text_display,tag=aim_trainer_rank_display_2,limit=1] text set value {"text":"S","color":"dark_green","bold":true}

# A
execute if score #rank_score timer_work matches 38..44 run data modify entity @e[type=minecraft:text_display,tag=aim_trainer_rank_display,limit=1] text set value {"text":"A","color":"aqua","bold":true}
execute if score #rank_score timer_work matches 38..44 run data modify entity @e[type=minecraft:text_display,tag=aim_trainer_rank_display_2,limit=1] text set value {"text":"A","color":"aqua","bold":true}

# B
execute if score #rank_score timer_work matches 30..37 run data modify entity @e[type=minecraft:text_display,tag=aim_trainer_rank_display,limit=1] text set value {"text":"B","color":"yellow","bold":true}
execute if score #rank_score timer_work matches 30..37 run data modify entity @e[type=minecraft:text_display,tag=aim_trainer_rank_display_2,limit=1] text set value {"text":"B","color":"yellow","bold":true}

# D
execute if score #rank_score timer_work matches 20..29 run data modify entity @e[type=minecraft:text_display,tag=aim_trainer_rank_display,limit=1] text set value {"text":"D","color":"gold","bold":true}
execute if score #rank_score timer_work matches 20..29 run data modify entity @e[type=minecraft:text_display,tag=aim_trainer_rank_display_2,limit=1] text set value {"text":"D","color":"gold","bold":true}

# F
execute if score #rank_score timer_work matches 1..19 run data modify entity @e[type=minecraft:text_display,tag=aim_trainer_rank_display,limit=1] text set value {"text":"F","color":"red","bold":true}
execute if score #rank_score timer_work matches 1..19 run data modify entity @e[type=minecraft:text_display,tag=aim_trainer_rank_display_2,limit=1] text set value {"text":"F","color":"red","bold":true}

# Scale: UNRANKED
execute if score #rank_score timer_work matches 0 run data modify entity @e[type=minecraft:text_display,tag=aim_trainer_rank_display,limit=1] transformation.scale set value [1.5f,1.5f,1.5f]
execute if score #rank_score timer_work matches 0 run data modify entity @e[type=minecraft:text_display,tag=aim_trainer_rank_display_2,limit=1] transformation.scale set value [1.6f,1.6f,1.6f]

# Scale: RANKED
execute if score #rank_score timer_work matches 1.. run data modify entity @e[type=minecraft:text_display,tag=aim_trainer_rank_display,limit=1] transformation.scale set value [3.0f,3.0f,3.0f]
execute if score #rank_score timer_work matches 1.. run data modify entity @e[type=minecraft:text_display,tag=aim_trainer_rank_display_2,limit=1] transformation.scale set value [5.0f,5.0f,5.0f]

# Scale: RANKED
execute if score #rank_score timer_work matches 50.. run data modify entity @e[type=minecraft:text_display,tag=aim_trainer_rank_display,limit=1] transformation.scale set value [2.5f,2.5f,2.5f]
execute if score #rank_score timer_work matches 50.. run data modify entity @e[type=minecraft:text_display,tag=aim_trainer_rank_display_2,limit=1] transformation.scale set value [3.0f,3.0f,3.0f]