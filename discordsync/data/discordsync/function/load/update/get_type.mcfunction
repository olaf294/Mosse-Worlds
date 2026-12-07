# If update avaiable
execute if score #av_major ds.config > #v_major ds.config run return run scoreboard players set #update ds.config 3
execute if score #av_minor ds.config > #v_minor ds.config run return run scoreboard players set #update ds.config 2
execute if score #av_patch ds.config > #v_patch ds.config run return run scoreboard players set #update ds.config 1

execute if score #av_major ds.config = #v_major ds.config \
        if score #av_minor ds.config = #v_minor ds.config \
        if score #av_patch ds.config = #v_patch ds.config run return run scoreboard players set #update ds.config 0

# If "dev build"
return run scoreboard players set #update ds.config -1