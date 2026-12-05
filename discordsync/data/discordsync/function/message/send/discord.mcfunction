scoreboard players add .total requests 1
scoreboard players add .discordsync requests 1

execute if score .secure_token ds.config matches 1 run function discordsync:__token__/prepare
$http headers storage discordsync:data header body storage discordsync:data body send "https://discord.com/api/v10/channels/$(id)/messages" POST
execute if score .secure_token ds.config matches 1 run function discordsync:__token__/zzz/wipe_header

# Clean message for next cycle
data remove storage discordsync:data body