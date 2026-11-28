# Stop timer
execute as @p run function skilltester:timer/stop {id:"hotkey"}

# Remove items
kill @e[type=item]

clear @a

tp @p 73 88 -90