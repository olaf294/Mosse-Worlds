execute if score .secure_token ds.config matches 1 run function discordsync:__token__/prepare
http store discordsync:data application headers storage discordsync:data header callback discordsync:load/load_callback send "https://discord.com/api/v10/applications/@me" GET
execute if score .secure_token ds.config matches 1 run function discordsync:__token__/zzz/wipe_header