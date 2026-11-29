# Setup blocks
execute as @p run function hotkey:randomize

# Remove items
kill @e[type=item]
kill @e[type=chicken]

# Give player kit
execute as @p run function kit:give/hotkeying

# TP player
tp @p 75 118 -99 -180.0 90.0

# Start timer
execute as @p run function skilltester:timer/start {id:"hotkey"}