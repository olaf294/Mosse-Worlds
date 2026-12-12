tellraw @a[distance=..8] {text:"Rᴀɴᴅᴏᴍ ᴡᴏʀʟᴅꜱ ʀᴇǫᴜᴇꜱᴛᴇᴅ.",color:yellow}

tellraw @a[tag=is_admin,tag=!ignore] {text:"Cᴀʟʟɪɴɢ API… (World Browser, Random)",color:"#333388"}

# Store data in HTTP
http callback code:browser/populate store a a send \
    "https://api.legiti.dev/v4/worlds/random?limit=6&project=deleted,enforce_whitelist,icon,locked,owner_name,owner_rank,raw_description,raw_name,version,visits,votes,whitelist_on_version_change,world_uuid"