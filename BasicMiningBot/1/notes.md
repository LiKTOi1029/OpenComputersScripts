# Notes
These are the mid-development notes I will leave for myself. I decided to make it public because someone else might find it 
useful that it's here to begin with.\
\
Firstly, it seems like the Geolyzer (the key upgrade in this bot's utility) is capable of using the function 
```Lua
local Component = require("component")
local Sides = require("sides")
local Geolyzer = Component.geolyzer
local ThisVariableHoldsBlockData = Geolyzer.analyze(Sides.front)
```
Which returns an assymetrical two dimensional table of key-value pairs of data regarding the block that was analyzed. The only 
real concern here is the energy usage which may or may not impact the bot. In this sense, it is quite clear that a battery 
upgrade is not necessarily needed, but if the bot is to check every single block in it's peripheral to see whether or not it is 
an ore then may as well just have battery upgrades to be able to keep going like that for some time. I suppose here is where the 
bot will have to figure out how to get back to its charger and to pathfind it too. I could make an instructions manual system of 
sorts for when the bot needs to come back for a refill on energy. However, this would need to be highly garbage collected and 
optimized for best battery performance. I mean, heck the very fact that I am analyzing blocks individually on its own is going to 
tank the robot. If I don't analyze every block that the bot sees then the bot will miss ores. If I take the hit and analyze blocks 
individually then the bot will run out of power very quickly.\
\
Then, I suppose I am alright with this tradeoff. I will sacrifice battery life for optimal ore mining. I hope it won't tank my 
power generators. Though, I doubt it'll take that much in terms of energy usage. The developer couldn't possibly have made the 
energy impact *that* bad.\
\
I just checked to see how deeply the data table nests. Yes, it seems that this is an asymmetrical two dimensional table I am 
working with here. There are only three items here.
```json
{
	name: "minecraft:stone",
	harvestTool: "pickaxe",
	properties:
	{
		variant: "stone"
	}
}
```
This seems to be how the table is structured as a whole. I will write down more as I figure out more.\
\
I have been tinkering around with how much energy the aforementioned `component.geolyzer.analyzer(...)` function consumes. I 
have decided that it is definitely not as bad as it could be. It coud have been far worse honestly. I estimate at least 3-4 
branches without running out of energy. This is more than enough for all of my intents and purposes.\
\
I learnt that I can use the inventory controller to check individual slots.
```lua
local Component = require("component")
local InventoryController = Component.inventory_controller
local Item = InventoryController.getStackInInternalSlot(1)
for i, v in pairs(Item) do
  io.write(i, " : ", v, "\n")
end
```
This means that I can then use this information to check when torches have run out. This way, when torches run out the robot 
will come back to refill. If I make it so the charging station is the same as the refilling station, I'll be able to have a 
single do-it-all coordinate as data. This in of itself will save a little bit of memory so that it can be used for other 
things. Now I am starting to formulate something tangible to work with.\
\
I can use a built-in Robot API function as seen underneath
```lua
local Robot = require("robot")
local WholeCapacity = 0
local MaximumCapacity = 1024
for InventorySlot = 1, 16, 1 do
  local Number = Robot.space(InventorySlot)
  WholeCapacity = MaximumCapacity-(WholeCapacity+Number)
end
print(WholeCapacity)
```
to print out how much space is being consumed by all of the stuff inside of the bot's inventory as a whole. This is done by 
iterating over all of the slots inside of the bot and checking how much space each slot has available by subtracting maximum 
capacity by the capacity currently being consumed.