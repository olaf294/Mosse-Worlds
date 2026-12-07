scoreboard players enable @s ds.config
execute as @s[scores={ds.config=1..}] run function discordsync:user_config/show
scoreboard players reset @s[scores={ds.config=1..}] ds.config