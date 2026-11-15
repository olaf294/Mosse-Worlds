data modify storage discordsync:data cm set from storage discordsync:data messages.response[-1]

# Default cutoff at 512 chars
data modify storage discordsync:data cm.content set string storage discordsync:data cm.content 0 511

# If command, process that
data modify storage discordsync:data cm.command set string storage discordsync:data cm.content 0 1
execute if data storage discordsync:data {cm:{command:"!"}} run function discordsync:message/process/command

# Message Processing
function discordsync:message/process/style

# Process MiniMessage
execute unless data storage discordsync:data {data:{parse_mm:0}} if data storage discordsync:data cm.content unless score .command ds.config matches 1 run return run function discordsync:message/minimessage/process_1 with storage discordsync:data cm

# Broadcast the message
function discordsync:message/send/ingame with storage discordsync:data cm.author

# Reset command status
scoreboard players set .command ds.config 0