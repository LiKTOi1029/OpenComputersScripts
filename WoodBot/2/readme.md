# Wood Bot (but the dumber version)
This wood farming bot is extremely rudimentary and made primarily for chopping down large volumes of trees hassle-free. 
This project is finished. There will be no further updates for the foreseeable future. Thus, here are the instructions for 
its use.
## Inventory Setup:
 * In slot 16 there should be the log that the bot will be mining. The bot can only mine a single type of wood at any given time.
 * In slot 15 there should be the boundary blocks in question, the boundary blocks in the inventory and the overworld must not be named or NBT tagged.
 * In slot 14 there should be the sapling block. This can be a different kind of tree or the same, however it must be available to the robot and it must be a sapling. Additionally, a robot can only plant up to 64 saplings at a time.
 * The bot does not automatically check its inventory contents. Refilling must be manually done.
 * The bot should have an axe of any kind equipped. Note, this has only been tested with VANILLA axes. Modded axes may bug.
 * Any floppy disk operating system works so long as it supports standard open computers robot api
## World Setup:
The robot must be placed on a charger and the charger itself must be on the ground while the robot must be on top of the 
charger. Ensure that the robot is placed on the bottom left corner of the tree farm with preferably 1 block of air between 
the robot charging station and the tree farm itself. The trees *must* be spaced 4 blocks in between one another and the 
boundary blocks must be placed in a ring formation around the whole tree farm with two blocks of air between the trees on 
all sides and the boundary ring itself. All of the displayed wool blocks are placeholder. Those may be any block.
![Topdown View](../../assets/Woodbot_2_readme-1.png)
![Spacing View 1](../../assets/Woodbot_2_readme-2.png)
![Spacing View 2](../../assets/Woodbot_2_readme-3.png)
![Boundary Blocks 1](../../assets/Woodbot_2_readme-5.png)
![Boundary Blocks 2](../../assets/Woodbot_2_readme-6.png)
## Requirements:
 * Tier 2 Computer Case
 * Tier 1 Processor
 * Tier 2 RAM
 * Tier 1 Screen
 * Keyboard
 * Tier 1 Hard Drive
 * Inventory Upgrade
 * Inventory Controller Upgrade
## Additional Notes:
No pull requests will be accepted regarding this script file. I only accept bug fixes. No major feature rewrites or additions.\
\
This was intentionally made small (and kind of dumb) to ensure the bot doesn't require majorly high requirements for ingame 
computers. This way, it is affordable to make and easy to use.\
\
This bot has been tested with birch trees. As a general rule of thumb, this robot is only capable of mining up a straight line 
and straight back downwards. It absolutely cannot handle branches and tree size variations.
## Known Bugs
 * When an entity obstructs the robot, it may move incorrectly/not move per scripted.
If you find anymore bugs, please do let me know in the issues (or pull request to fix it yourself).