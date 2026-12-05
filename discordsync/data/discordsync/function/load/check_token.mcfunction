function discordsync:__token__/prepare
execute unless data storage discordsync:data header.Authorization run return run \
    tellraw @a[tag=is_admin] [{text:"",hover_event:{action:show_text,value:{text:"ʏᴏᴜ ɴᴇᴇᴅ ᴛᴏ ꜱᴇᴛᴜᴘ ᴛʜᴇ ᴄᴏɴꜰɪɢ ʙᴇꜰᴏʀᴇ ᴜꜱɪɴɢ DɪꜱᴄᴏʀᴅSʏɴᴄ!\nᴄʟɪᴄᴋ ʜᴇʀᴇ ᴛᴏ ᴏᴘᴇɴ ᴛʜᴇ ᴄᴏɴꜰɪɢ ᴅɪᴀʟᴏɢ.\n\nᴛʜɪꜱ ɪꜱꜱᴜᴇ ᴍɪɢʜᴛ ᴀʟꜱᴏ ʙᴇ ᴄᴀᴜꜱᴇᴅ ʙʏ ᴀɴ ɪɴᴄᴏʀʀᴇᴄᴛ ꜱᴇᴛᴜᴘ ᴏꜰ ᴛʜᴇ ᴛᴏᴋᴇɴ ɪɴ ᴛʜᴇ ᴅᴀᴛᴀᴘᴀᴄᴋ ɪᴛꜱᴇʟꜰ.",color:yellow}},click_event:{action:suggest_command,command:"/function discordsync:_settings/init_dialog"}},{text:"👾 Dɪꜱᴄᴏʀᴅ",color:"#9999ff"},{text:"Sʏɴᴄ",color:"#7777ff"},{text:" » ",color:gray},{text:"ꜱᴇᴛᴜᴘ ʀᴇǫᴜɪʀᴇᴅ! ʜᴏᴠᴇʀ ꜰᴏʀ ɪɴꜰᴏ.",color:red,bold:1b}]

schedule function discordsync:load/load 30