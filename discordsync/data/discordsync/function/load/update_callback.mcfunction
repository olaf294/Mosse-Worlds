execute store result score .avaiable_version ds.config run data get storage discordsync:data temp.version.response.integer

# if update avaiable
execute if score .avaiable_version ds.config > .version ds.config if score .notification_sent ds.config matches 0 as @a[tag=is_dev] run function discordsync:load/update/avaiable

# if updated: reset notification
execute if score .avaiable_version ds.config = .version ds.config run scoreboard players set .notification_sent ds.config 0

# if version higher than what found
execute if score .avaiable_version ds.config < .version ds.config run function discordsync:load/update/dev_notification