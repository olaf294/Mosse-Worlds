execute if score .secure_token ds.config matches 1 run function discordsync:__token__/prepare
$http store discordsync:data messages headers storage discordsync:data header send "https://discord.com/api/v10/channels/$(id)/messages?limit=1" GET
execute if score .secure_token ds.config matches 1 run function discordsync:__token__/zzz/wipe_header