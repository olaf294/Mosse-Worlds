# args:
#   reason  (str)   : reason to be displayed as ban reason

# Remove tag
tag @s remove legitermoose.is_playing

tag @s add legitermoose.global_banned

data modify storage legitermoose:bans global append value {id:[],reason:"none"}
data modify storage legitermoose:bans global[-1].id set from entity @s UUID
$data modify storage legitermoose:bans global[-1].reason set value "$(reason)"

function legitermoose:util/get_name
$tellraw @a [{storage:"legitermoose:temp",nbt:playername,interpret:1b,color:yellow},{text:" ʜᴀꜱ ʙᴇᴇɴ ʙᴀɴɴᴇᴅ. Rᴇᴀꜱᴏɴ: '",color:gold},{text:"$(reason)",color:yellow},{text:"'.",color:gold}]

tp @s 0 64 0 0 8
gamemode adventure @s
item fill entity @s code:all_slots with air

function legitermoose:mosse/enter_spawn

scoreboard players reset @s worldid
scoreboard players reset @s legitermoose.rank
scoreboard players reset @s legitermoose.gamemode
$tellraw @s [{text:"Yᴏᴜ ʜᴀᴠᴇ ʙᴇᴇɴ ʙᴀɴɴᴇᴅ.\nRᴇᴀꜱᴏɴ: ",color:red},"$(reason)"]