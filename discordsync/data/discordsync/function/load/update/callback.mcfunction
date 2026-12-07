# Store version
execute store result score #av_major ds.config run data get storage discordsync:data temp.version.response.major
execute store result score #av_minor ds.config run data get storage discordsync:data temp.version.response.minor
execute store result score #av_patch ds.config run data get storage discordsync:data temp.version.response.patch

# get update type (>0 = Update, 0 = current, <0 = Dev build)
function discordsync:load/update/get_type

execute if score #update ds.config matches 1.. as @a[tag=is_dev] run return run function discordsync:load/update/avaiable

# if updated: reset notification
execute if score #update ds.config matches 0 run return run scoreboard players set .notification_sent ds.config 0

# if version higher than what found
function discordsync:load/update/dev_notification