## Config
# default config\
    1 = modern, 2 = vanilla, 3 = lobby (legitidevs), 4 = chatsync, 5 = lobby (moose)
execute unless score @s ds.style matches -2147483648..2147483647 run scoreboard players set @s ds.style 1


## Triggers
# Config
scoreboard players enable @s ds.config
execute as @s[scores={ds.config=1..}] run function discordsync:user_config/show
scoreboard players reset @s[scores={ds.config=1..}] ds.config

# Send
scoreboard players enable @s ds.send
execute as @s[scores={ds.send=1..}] run function discordsync:send/give_book_or_send
scoreboard players reset @s[scores={ds.send=1..}] ds.send


# Auto-Send
execute if items entity @s weapon.mainhand written_book[custom_data={discordsync_send:1b}] run function discordsync:send/set_content with entity @s SelectedItem.components.minecraft:written_book_content.pages[0]


## Join Detection
# First join
execute unless score @s ds.id matches -2147483648..2147483647 run function discordsync:util/first_join

# All joins
execute as @s[scores={ds.rejoin=1..}] run function discordsync:util/joined