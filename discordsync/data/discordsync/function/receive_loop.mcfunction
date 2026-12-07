execute unless data storage discordsync:data messages.response[] run return 0

execute unless data storage discordsync:data messages.response[-1].author.bot run function discordsync:message/process/process
data remove storage discordsync:data messages.response[-1]

# Fix: Delay when parsing MiniMessage
execute if data storage discordsync:data {data:{parse_mm:0}} run return run function discordsync:receive_loop
schedule function discordsync:receive_loop 4t