local Robot = require("robot")
local Component = require("component")
local Sides = require("sides")
local InventoryController = Component.inventory_controller
local Geolyzer = Component.geolyzer
local Main = {}
Main.Settings = {}
Main.Settings.Type = "BRANCH"
Main.Settings.TypeDetails = {}
Main.Settings.TypeDetails["BRANCH"] = {}
Main.Settings.TypeDetails["BRANCH"].BranchLength = 16
Main.Settings.TypeDetails["BRANCH"].BranchCount = 8
Main.Settings.TypeDetails["BRANCH"].BranchDimensions = {X = 1, Y = 2}
Main.Settings.TypeDetails["BRANCH"].TorchPlacementDistance = 13
Main.Settings.TargetOres = -- This table is primarily used for holding onto ores the robot will mine. Should be able to be changed via SETTINGS command
{
  -- Intentionally left empty. Have not implemented input from file yet, it will have to be done manually every time the application closes and reopens.
}
Main.Settings.ValidOres = -- This table is primarily used for holding onto valid ore data. Should be able to be changed via SETTINGS command
{
  ["minecraft:iron_ore"] = true,
  ["minecraft:coal_ore"] = true,
  ["minecraft:redstone_ore"] = true,
  ["minecraft:lapis_lazuli_ore"] = true,
  ["minecraft:gold_ore"] = true,
  ["minecraft:diamond_ore"] = true,
}
Main.Tablify = {}
Main.Tablify.Normal = function(Input, Delimiter)
  local ParsingString, ResultingTable, Len = "", {}, Input:len()
  for Index = 1, Len, 1 do
	local Sub = Input:sub(Index, Index)
	if Len == Index then
	  ParsingString = ParsingString .. Sub
	  ResultingTable[#ResultingTable+1] = ParsingString
	  ParsingString = nil
	elseif Sub == Delimiter then
	  ResultingTable[#ResultingTable+1] = ParsingString
	  ParsingString = ""
	else
	  ParsingString = ParsingString .. Sub
	end
  end
  return ResultingTable
end
Main.Functionality = {}
Main.Functionality.SubFunctions = {}
Main.Functionality.SubFunctions["Test"] = function()
  -- This is primarily for testing purposes as of right now. However, this will probably be used in the near future anyways.
end
Main.Functionality["BRANCH"] = function()
  io.write("// Mining has begun!\n")
  local Data
  local Condition = false
  local TorchCounter = 0
  local function CheckForOres()
	local AlreadyVisited = {}
	local Checks = {Geolyzer.analyze(Sides.front), Geolyzer.analyze(Sides.up), Geolyzer.analyze(Sides.left), Geolyzer.analyze(Sides.right), Geolyzer.analyze(Sides.down)}
	local FirstCheck = 1
	
	local function DFSEntryPoint(FirstCheck)
	  for Index, Value in ipairs(Checks) do
		
	  end
	end
	DFSEntryPoint(FirstCheck)
	return true
  end
  local function CheckInventory()
	local InventorySpace = 0
	local MaximumInventorySpace = 960 -- 15*64 because the 16th slot is reserved for torches.
	for Index = 1, 16, 1 do
	  local Number = Robot.space(Index)
	  InventorySpace = MaximumInventorySpace - (Number + InventorySpace)
	end
	io.write("// ", Result[1], "\n")
  end
  local function MineForward()
	Robot.swing()
	Robot.forward()
	-- Check for ores
	Robot.swingDown()
	Robot.down()
	-- Check for ores
	Robot.up()
	if TorchCounter = 13 then
	  Robot.select(16)
	  Robot.placeDown()
	  TorchCounter = 0
	end
  end
  while not Condition do
	
	
	Condition = true
  end
  return true
end
Main.Commands = {}
Main.Commands.SettingsOptions = {}
Main.Commands.SettingsOptions["1"] = function()
  local function Init()
	io.write("~/SETTINGS# Please type the full Minecraft block\n")
	io.write("~/SETTINGS# ID of all the ores you wish to add.\n")
	io.write("~/SETTINGS# To remove ores, use 'rem minecraft:ore'\n")
	io.write("~/SETTINGS# To list ores, use 'list'\n")
	io.write("~/SETTINGS# To add ores, use 'add minecraft:ore'\n")
	io.write("~/SETTINGS# To clear all ores, use 'clear'\n")
	io.write("~/SETTINGS# To go back, use 'back'\n")
	io.write("~/SETTINGS# To see this text again, use 'help'\n")
	io.write("~/SETTINGS# ")
  end
  Init()
  repeat
	local Input = io.read("*line"):lower() -- I did lowercase instead of uppercase here because item and block ids are all in lowercase and as block id comparisons will strictly be string comparisons it is important that the characters match exactly.
	if Input ~= "back" then
	  Input = Main.Tablify.Normal(Input, " ")
	  if Input[1] == "add" then
		if Main.Settings.TargetOres[Input[2]] then
		  io.write("~/SETTINGS# The ore is already on the list\n")
		else
		  io.write("~/SETTINGS# The ore has been added\n")
		  Main.Settings.TargetOres[Input[2]] = true
		end
	  elseif Input[1] == "rem" then
		if Main.Settings.TargetOres[Input[2]] then
		  io.write("~/SETTINGS# Ore removed\n")
		  Main.Settings.TargetOres[Input[2]] = nil
		else
		  io.write("~/SETTINGS# Ore is not targetted, are you sure you\n")
		  io.write("~/SETTINGS# spelt it correctly?\n")
		end
	  elseif Input[1] == "list" then
		for Key, Value in pairs(Main.Settings.TargetOres) do
		  io.write(Key, "\n")
		end
	  elseif Input[1] == "clear" then
		Main.Settings.TargetOres = {}
	  elseif Input[1] == "help" then
	    Init()
	  else
		io.write("~/SETTINGS# Command not found!\n")
	  end
	end
  until Input == "back"
end
Main.Commands.SettingsOptions["2"] = function()
  local function Init()
	io.write("~/SETTINGS# Please type the full Minecraft block\n")
	io.write("~/SETTINGS# ID of all the ores you wish to add.\n")
	io.write("~/SETTINGS# To remove ores, use 'rem minecraft:ore'\n")
	io.write("~/SETTINGS# To list ores, use 'list'\n")
	io.write("~/SETTINGS# To add ores, use 'add minecraft:ore'\n")
	io.write("~/SETTINGS# To clear all ores, use 'clear'\n")
	io.write("~/SETTINGS# To go back, use 'back'\n")
	io.write("~/SETTINGS# To see this text again, use 'help'\n")
	io.write("~/SETTINGS# ")
  end
  Init()
  repeat
	local Input = io.read("*line"):lower()
	if Input ~= "back" then
	  Input = Main.Tablify.Normal(Input, " ")
	  if Input[1] == "add" then
		if Main.Settings.ValidOres[Input[2]] then
		  io.write("~/SETTINGS# The ore is already on the list\n")
		else
		  io.write("~/SETTINGS# The ore has been added\n")
		  Main.Settings.TargetOres[Input[2]] = true
		end
	  elseif Input[1] == "rem" then
		if Main.Settings.ValidOres[Input[2]] then
		  io.write("~/SETTINGS# Ore removed\n")
		  Main.Settings.ValidOres[Input[2]] = nil
		else
		  io.write("~/SETTINGS# Ore is not targetted, are you sure you\n")
		  io.write("~/SETTINGS# spelt it correctly?\n")
		end
	  elseif Input[1] == "list" then
		for Key, Value in pairs(Main.Settings.TargetOres) do
		  io.write(Key, "\n")
		end
	  elseif Input[1] == "clear" then
		Main.Settings.ValidOres = {}
	  elseif Input[1] == "help" then
	    Init()
	  else
		io.write("~/SETTINGS# Command not found!\n")
	  end
	end
  until Input == "back"
end
Main.Commands.SettingsOptions["3"] = function()
  io.write("~/SETTINGS# Not implemented!\n")
end
Main.Commands["MINE"] = function(Command)
  io.write("~/MINE# You must be underground for the robot to\n")
  io.write("~/MINE# work as intended. Are you underground?\n")
  io.write("~/MINE# (Y/n)\n")
  io.write("~/MINE# ")
  local Input
  repeat
	Input = io.read("*line"):upper()
  until Input == "Y" or Input == "N"
  if Input == "N" then
	io.write("~/MINE# Returning back to main menu\n")
	return true
  end
  return Main.Functionality[Main.Settings.Type]()
end
Main.Commands["SETTINGS"] = function()
  io.write("~/SETTINGS# (1) Target Ores\n")
  io.write("~/SETTINGS# (2) Valid Ores\n")
  io.write("~/SETTINGS# (3) Mining Method\n")
  io.write("~/SETTINGS# (BACK) Return To Main Menu\n")
  io.write("~/SETTINGS# ")
  repeat
	local Input = io.read("*line"):upper()
	if Input ~= "BACK" then
	  Input = Main.Tablify.Normal(Input, " ")
	  Main.Commands.SettingsOptions[Input]()
	else
	  io.write("~/SETTINGS# Not a valid option!\n")
	end
  until Input == "BACK"
end
repeat
  io.write("~# ")
  local Input = io.read("*line"):upper()
  if Input ~= "EXIT" then
	if Main.Commands[Input] then
	  Main.Commands[Input]()
	else
	  io.write("~# Command not found!\n")
	  io.write("~# Please use 'help' for more information\n")
	end
  end
until Input == "EXIT"