data remove storage discordsync:data data
data remove storage discordsync:data body
data remove storage discordsync:data header

data remove storage discordsync:data cm
data remove storage discordsync:data messages
data remove storage discordsync:data user

data remove storage discordsync:data playerlist

data remove storage discordsync:data temp

scoreboard objectives remove ds.id
scoreboard objectives remove ds.rejoin
scoreboard objectives remove ds.config
scoreboard objectives remove ds.style
scoreboard objectives remove ds.send
scoreboard objectives remove ds.should_get

kill e-0-0-0-e
fill 1000 49 3 1000 49 4 air
fill 1000 50 5 1000 50 6 air
forceload remove 990 10