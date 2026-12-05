execute if score .notification_sent ds.config matches 0 run tellraw @s [{text:"",click_event:{action:open_url,url:"https://github.com/olaf294/Mosse-Worlds/tree/main/discordsync"}},\
 {text:"👾 Dɪꜱᴄᴏʀᴅ",color:"#9999ff"},{text:"Sʏɴᴄ",color:"#7777ff"},{text:" » ",color:gray},{text:"ᴀɴ ᴜᴘᴅᴀᴛᴇ ɪꜱ ᴀᴠᴀɪᴀʙʟᴇ: ",color:yellow},\
 {storage:"discordsync:data",nbt:"temp.version.response.version",interpret:1b,color:green},{text:"\nᴄʟɪᴄᴋ ʜᴇʀᴇ ᴛᴏ ᴅᴏᴡɴʟᴏᴀᴅ ᴛʜᴇ ɴᴇᴡᴇꜱᴛ ᴠᴇʀꜱɪᴏɴ.",color:"#0099ff",underlined:1b}]

# Notify every 3 reloads
scoreboard players add .notification_sent ds.config 1
execute if score .notification_sent ds.config matches 3 run scoreboard players set .notification_sent ds.config 0