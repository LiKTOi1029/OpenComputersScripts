local Robot = require("robot")
local Component = require("component")
local Debug = Component.debug
local Main = {}
Main.Settings = {}
Main.Settings.Type = "BRANCH"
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
Main.Functionality["BRANCH"] = function()
  
  return true
end
Main.Commands = {}
Main.Commands["MINE"] = function(Command)
  io.write("+O You must be underground for the robot to\n")
  io.write("+O work as intended. Are you underground?.\n")
  io.write("+O (Y/n)\n")
  io.write("~# ")
  local Input
  repeat
	Input = io.read("*line"):upper()
  until Input == "Y" or Input == "N"
  if Input == "N" then
	io.write("+O Returning back to main menu\n")
	return true
  end
  return Main.Functionality[Main.Settings.Type]()
end
repeat
  io.write("~# ")
  local Input = io.read("*line"):upper()
  if Input ~= "EXIT" then
	Input = Main.Tablify.Normal(Input, " ")
	if Main.Commands[Input[1]] then
	  Main.Commands[Input[1]](Input)
	else
	  io.write("<X Command not found!\n")
	  io.write("<X Please use 'help' for more information\n")
	end
  end
until Input == "EXIT"