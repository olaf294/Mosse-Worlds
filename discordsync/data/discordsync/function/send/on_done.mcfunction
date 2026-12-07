advancement revoke @s only discordsync:book

# If you have a written book
execute if items entity @s weapon.mainhand written_book run return run function discordsync:send/set_content with entity @s SelectedItem.components.minecraft:written_book_content.pages[0]

# if you pressed done
function discordsync:send/set_content with entity @s SelectedItem.components.minecraft:writable_book_content.pages[0]