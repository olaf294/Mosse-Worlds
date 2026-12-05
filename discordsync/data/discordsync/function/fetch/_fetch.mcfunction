execute if score .secure_token ds.config matches 1 run function discordsync:__token__/prepare
$http store discordsync:data messages headers storage discordsync:data header callback discordsync:receive send "https://discord.com/api/v10/channels/$(id)/messages?$(limit)after=$(prev_id)" GET
execute if score .secure_token ds.config matches 1 run function discordsync:__token__/zzz/wipe_header