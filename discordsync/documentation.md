# DiscordSync documentation

## Introduction
To get started creating an add-on for DiscordSync, you should familiarize with these best practices: 



## Commands
### Using `#ds-addons:commands`
Use the function tag to append your own custom code for commands.
Example code in your function:

    ## MATCHING commands (use this for commands that need to match exactly)
    # This example adds a command "example".
    execute if data storage discordsync:data cm{cmd:"example"} run return run function <a function here>


    ## STARTING_WITH commands (use this for commands that have a player name / a number / other content after tha actual command. Add 1 to the length of the command in the "set string" command as the last parameter.)
    # This example adds a command "command" that also has another parameter.

    data modify storage discordsync:data cm.cmd set string storage discordsync:data cm.content 1 9
    execute if data storage discordsync:data cm{cmd:"example2"} run return run function <a function here>


### Editing the `!help` message
Use the function tag `#ds-addons:edit_help` for this. Currently, only overrides of the message are supported.


### Disabling Triggers
To disable `/trigger ds.config`, set the score `.user_config ds.config` to 0.
To disable `/trigger ds.send`, set the score `.send_discord ds.config` to 0.


## Data structure
Everything is contained in the storage `discordsync:data`. Additionally, there are a few scoreboards for per-user data and other miscellaneous settings.
The storage has 5 (important) objects: 

1. A `temp` section for storing temporary values. Functions like `discordsync:util/get_name` store their output here, for example `discordsync:data temp.name`.
2. A `body` section for storing the request body. This holds the message and embed data, as well as other important tags for Discord to receive.
3. A `header` section that stores the `Token` and the `Content-Type` HTTP header fields.
4. A `data` section holding all settings from the config, such as the Channel ID, the Bot Token (copy) and other required information. Certain functions in the project might require setting a field in here for processing.
5. A `cm` (current message) section with the response from the Discord API about the most recent scanned message. Please refer to the Discord API for information on the structure of this object. 
*This section will be expanded in the future.*

## Sending an output
To output to Discord, use these steps:

1. Set up the `body.content` string in the `discordsync:data` storage:

    `data modify storage discordsync:data body.content set value "your output here"`

2. Run the function `discordsync:message/send/discord` with the parameters `with storage discordsync:data data`