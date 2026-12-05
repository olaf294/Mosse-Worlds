# DiscordSync Token file

**READ BEFORE USING - SCREWING UP CAN CAUSE YOU PAIN.**
The file will contain your Discord bot token used for syncing and command functionality.

## Setting Up
1. Rename the file to `prepare.mcfunction`, thus removing `.TEMPLATE` from the end.
2. Add the file to .gitignore (STRONGLY RECOMMENDED).
   Please, MAKE SURE that it is included WITHOUT the '.TEMPLATE' extension.
3. Replace the text "YOUR_TOKEN_HERE" (and ONLY that text, LEAVE THE QUOTES THERE) with your Discord token.

# IMPORTANT:
- NEVER share the file when using this feature.
- Add the file to your `.gitignore` if your project is source-avaiable. If not, do it anyway to be sure.
    Example line for Mosse Worlds: `discordsync/data/discordsync/function/__token__/prepare.mcfunction`
- DO NOT interact, move or delete the `zzz` folder! It contains important files that are REQUIRED for operating properly.
- Enter ONLY the token. No "Bot " prefix, this is done for you.
- DO NOT alter the structure of the following command. ONLY THE STRING PART SHOULD BE CHANGED.

Code snipppet (Replace `YOUR_TOKEN_HERE` with your actual token!):
```mcfunction
#                                                       vvv ENTER TOKEN HERE vvv (ONLY TOKEN, NO QUOTES, NO PREFIX)
data modify storage discordsync:data data.token set value "YOUR_TOKEN_HERE"
```