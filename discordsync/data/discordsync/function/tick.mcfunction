## All player tick
execute as @a run function discordsync:tick/all_players

## Leave detect
scoreboard players operation .players_prev ds.config = .players ds.config
execute store result score .players ds.config if entity @a
execute if score .players ds.config < .players_prev ds.config as @a run function discordsync:util/ld/as_all
execute if score .players ds.config < .players_prev ds.config run function discordsync:util/ld/left with storage discordsync:data playerlist[0]