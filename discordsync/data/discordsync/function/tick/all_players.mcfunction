## Config
# default config\
    1 = modern, 2 = vanilla, 3 = lobby (legitidevs), 4 = chatsync, 5 = lobby (moose)
execute unless score @s ds.style matches -2147483648..2147483647 run scoreboard players set @s ds.style 1


## Triggers (Config, Send)
execute if score .user_config ds.config matches 1 run function discordsync:tick/triggers/config
execute if score .send_discord ds.config matches 1 run function discordsync:tick/triggers/send


## Join Detection
# First join
execute unless score @s ds.id matches -2147483648..2147483647 run function discordsync:util/first_join

# All joins
execute as @s[scores={ds.rejoin=1..}] run function discordsync:util/joined