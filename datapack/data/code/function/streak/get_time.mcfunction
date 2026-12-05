# store in the number score
scoreboard players operation .day ds.realtime = .time time

# get it as the day
scoreboard players operation .day ds.realtime /= 86400 numbers

# get yesterday
execute store result score .yesterday ds.realtime run scoreboard players remove .day ds.realtime 1
scoreboard players add .day ds.realtime 1

execute as @a unless score @s ds.prev_day = .day ds.realtime run function code:streak/check_day