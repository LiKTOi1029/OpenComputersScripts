local LocalizedTablify = {}
LocalizedTablify.NORMAL = function(Input, Delimiter)
  local Len = Input:len()
  local ResultingTable, ParsingString = {}, ""
  for Index = 1, Len, 1 do
	local Sub = Input:sub(Index, Index)
	if Len == Index then
	  ParsingString = ParsingString .. Sub
	  ResultingTable[#ResultingTable+1] = ParsingString
	  ParsingString = nil
	elseif Sub == Delimiter
	  ResultingTable[#ResultingTable+1] = ParsingString
	  ParsingString = ""
	else
	  ParsingString = ParsingString .. Sub
	end
  end
  return ResultingTable
end

local Main =
{
  VERSION = "v0.1-a"
}
Main.Settings =
{
  ["SIZE"] = {3, 3},
}
Main.Functionality =
{
  ["SET"] = function(FullCommand)
	if Main.Settings[FullCommand[2]] then
	  table.remove(FullCommand, 1)
	  table.remove(FullCommand, 1)
	  for Index, Value in ipairs(FullCommand) do
		Main.Settings[Index] = Value
	  end
	end
  end,
  ["START"] = function(FullCommand)
	
  end
}
local RobotAPI = require("robot")
local Sides = require("sides")
function Main.Interface()
  repeat
	local Input = io.read("*line"):upper()
	if Input ~= "EXIT" then
	  local TablifiedInput = LocalizedTablify.NORMAL(Input, " ")
	  local Result = Main.Functionality[TablifiedInput[1]](TablifiedInput)
	end 
  until Input == "EXIT"
end
function Main.Init()
  io.write(" >> LUMBER BOT CLI VERSION ", Main.VERSION, "\n")
  io.write(" >> PLEASE ENSURE YOUR BOT CONTAINS: \n")
  io.write(" >> A TIER 2 CASE\n")
  io.write(" >> A TIER 2 MEMORY-RAM\n")
  io.write(" >> A TIER 1 HARDDRIVE\n")
  io.write(" >> AN INVENTORY EXPANSION UPGRADE\n")
  io.write(" >> AN INVENTORY CONTROLLER UPGRADE\n")
  io.write(" >> FOR OPTIMAL PERFORMANCE.\n")
  Main.Interface()
end
Main.Init()