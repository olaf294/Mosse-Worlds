execute if score .secure_token ds.config matches 1 run function discordsync:__token__/prepare
$http callback discordsync:util/server_roles/callback headers storage discordsync:data header store discordsync:data user send "https://discord.com/api/v10/guilds/$(gid)/members/$(mid)"
execute if score .secure_token ds.config matches 1 run function discordsync:__token__/zzz/wipe_header