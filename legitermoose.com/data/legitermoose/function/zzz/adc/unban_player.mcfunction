# args:
#   UUID: player uuid to unban

$data remove storage legitermoose:bans global[{id:$(UUID)}]
tellraw @s {text:"Yᴏᴜ ʜᴀᴠᴇ ʙᴇᴇɴ ᴜɴʙᴀɴɴᴇᴅ.",color:green}


function legitermoose:util/get_name
tellraw @a [{storage:"legitermoose:temp",nbt:playername,interpret:1b,color:yellow},{text:" ʜᴀꜱ ʙᴇᴇɴ ᴜɴʙᴀɴɴᴇᴅ.",color:gold}]


tag @s remove legitermoose.global_banned