scoreboard players set #found portalScan 1
tp @p -24.5 82 -13.5 150 20
place template minecraft:portal_island -41 79 -24
execute as @p run function skilltester:timer/stop {id:"portal"}
scoreboard players set #found portalScan 0