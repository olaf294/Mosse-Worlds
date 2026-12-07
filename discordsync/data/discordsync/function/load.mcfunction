## Setup 
# Scoreboards
scoreboard objectives add ds.rejoin custom:leave_game
scoreboard objectives add ds.config trigger
scoreboard objectives add ds.send trigger
scoreboard objectives add ds.style dummy
scoreboard objectives add ds.should_get dummy
scoreboard objectives add ds.id dummy

scoreboard objectives add requests dummy

# load the armor stand with supporting block(s)
forceload add 990 10
execute unless entity e-0-0-0-e run summon armor_stand 1000 50 4 {UUID:[I;14,0,0,14]}
execute unless block 1000 49 4 command_block run setblock 1000 49 4 command_block
execute unless block 1000 49 3 chain_command_block run setblock 1000 49 3 chain_command_block[facing=north]{Command:"playerlist @a header clear",auto:1b}

# Additional: Remove redundant token
execute if score .secure_token ds.config matches 1 run data remove storage discordsync:data data.token



## Set Version - Mmp format
# current version: v1.5.0
scoreboard players set .version ds.config 150
scoreboard players set #v_major ds.config 1
scoreboard players set #v_minor ds.config 5
scoreboard players set #v_patch ds.config 0



## Default Values
execute unless score .user_config ds.config matches -2147483648..2147483647 run scoreboard players set .user_config ds.config 1
execute unless score .send_discord ds.config matches -2147483648..2147483647 run scoreboard players set .send_discord ds.config 1


## /http On Load
# Reminder to set the Bot Token
execute unless score .secure_token ds.config matches 1 unless data storage discordsync:data header.Authorization run tellraw @a[tag=is_admin] [{text:"",hover_event:{action:show_text,value:{text:"ʏᴏᴜ ɴᴇᴇᴅ ᴛᴏ ꜱᴇᴛᴜᴘ ᴛʜᴇ ᴄᴏɴꜰɪɢ ʙᴇꜰᴏʀᴇ ᴜꜱɪɴɢ DɪꜱᴄᴏʀᴅSʏɴᴄ!\nᴄʟɪᴄᴋ ʜᴇʀᴇ ᴛᴏ ᴏᴘᴇɴ ᴛʜᴇ ᴄᴏɴꜰɪɢ ᴅɪᴀʟᴏɢ.",color:yellow}},click_event:{action:suggest_command,command:"/function discordsync:_settings/init_dialog"}},{text:"👾 Dɪꜱᴄᴏʀᴅ",color:"#9999ff"},{text:"Sʏɴᴄ",color:"#7777ff"},{text:" » ",color:gray},{text:"ꜱᴇᴛᴜᴘ ʀᴇǫᴜɪʀᴇᴅ! ʜᴏᴠᴇʀ ꜰᴏʀ ɪɴꜰᴏ.",color:red,bold:1b}]
execute unless score .secure_token ds.config matches 1 if data storage discordsync:data header.Authorization run function discordsync:load/load
execute if score .secure_token ds.config matches 1 run function discordsync:load/check_token

# First call to get last message
function discordsync:fetch/once_ncb with storage discordsync:data data

# next few calls
function discordsync:fetch/once with storage discordsync:data data
schedule function discordsync:fetch/std 40 replace