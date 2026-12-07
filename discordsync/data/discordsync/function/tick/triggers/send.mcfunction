scoreboard players enable @s ds.send
execute as @s[scores={ds.send=1..}] run function discordsync:send/give_book_or_send
scoreboard players reset @s[scores={ds.send=1..}] ds.send