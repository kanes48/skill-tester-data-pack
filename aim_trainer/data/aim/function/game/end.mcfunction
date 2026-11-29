
# Stop the game.
scoreboard players set #running aim_data 0

# Display the end title.
title @s title {"text":"TIME'S UP!","color":"gold","bold":true}

# Display the final score.
title @s subtitle [{"text":"Final score: ","color":"yellow"},{"score":{"name":"@s","objective":"aim_score"}}]

# Check for a new best score
execute if score @s aim_score > #best_score aim_data run title @s title {"text":"NEW HIGH SCORE!","color":"gold","bold":true}

# Save the new best score only if it is higher
execute if score @s aim_score > #best_score aim_data run scoreboard players operation #best_score aim_data = @s aim_score

# Hide the timer.
bossbar set aim:timer visible false

# Remove the active target.
function aim:target/remove

# Remove the wall
fill 129 102 -62 129 108 -48 minecraft:air

# Remove the fence
fill 121 102 -70 121 102 -40 minecraft:air

clear @p

effect clear @p

tp @p 42 58 -8

# Remove the player tag.
tag @s remove aim_player

# Play a completion sound.
playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1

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
