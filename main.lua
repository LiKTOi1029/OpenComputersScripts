local Robot = require("robot")
local Component = require("component")
local Sides = require("sides")
local Main = {}
Main.Settings = {}
Main.Settings.Size = 2
Main.Counters = {}
Main.Counters.Trees = 0
Main.TemporaryVariables = {}
Main.TemporaryVariables.TreeCounter = 0
Main.Functionality = {}
Main.Functionality.ChopTree = function()
  Robot.swing()
  Robot.suck()
  Robot.forward()
  Robot.swingDown()
  Robot.suckDown()
  Robot.select(14)
  Robot.placeDown()
  Robot.select(16)
  local Result = true
  repeat
	Robot.swingUp()
	Robot.suckUp()
	Robot.up()
	Result = Robot.compareUp()
  until not Result
  Result = false
  repeat
	Robot.down()
	Result = Robot.detectDown()
  until Result
end
Robot.select(16)
for IndexOne = 1, Main.Settings.Size, 1 do
  repeat
	local Boolean = Robot.compare()
	if Boolean then Main.Functionality.ChopTree()
	else Robot.forward() end
	Robot.select(15)
	Boolean = Robot.compare()
	Robot.select(16)
  until Boolean
  
  if IndexOne % 2 == 1 then Robot.turnRight()
  else Robot.turnLeft() end
  for Index = 1, 5, 1 do
	Robot.forward()
  end
  if IndexOne ~= Main.Settings.Size then
	if IndexOne % 2 == 1 then Robot.turnRight()
	else Robot.turnLeft() end
  else
	if IndexOne % 2 == 1 then
	  Robot.turnLeft()
	  local Result = false
	  Robot.select(15)
	  repeat
		Robot.forward()
		Result = Robot.compare()
	  until Result
	  Robot.turnLeft()
	  Result = false
	  repeat
		Robot.forward()
		Result = Robot.compare()
	  until Result
	  Robot.turnLeft()
	  Result = false
	  repeat
		Robot.forward()
		Result = Robot.compare()
	  until Result
	  Robot.turnLeft()
	  Robot.forward()
	  Robot.forward()
	  Robot.turnLeft()
	else
	  Robot.turnRight()
	  local Result = false
	  Robot.select(15)
	  repeat
		Robot.forward()
		Result = Robot.compare()
	  until Result
	  Robot.turnRight()
	  Result = false
	  repeat
		Robot.forward()
		Result = Robot.compare()
	  until Result
	  Robot.turnAround()
	  Robot.forward()
	  Robot.forward()
	  Robot.turnLeft()
	end
  end
end