local Robot = require("robot")
local Component = require("component")
local Sides = require("sides")
local Main = {}
Main.Settings = {}
Main.Settings.Size = {3, 3}
Main.Counters = {}
Main.Counters.Trees = 0
Main.Limits = {}
Main.Limits.Trees = Main.Settings.Size[1]*Main.Settings.Size[2]
Main.TemporaryVariables.TreeCounter = 0
Main.Functionality = {}
Main.Functionality.ChopTree = function()
  Robot.swing()
  Robot.suck()
  Robot.forward()
  Robot.swingDown()
  Robot.suckDown()
  local Result = true
  repeat
	Robot.swingUp()
	Robot.suckUp()
	Robot.Up()
	Result = Robot.compareUp()
  until not Result
  Result = false
  repeat
	Robot.down()
	Result = Robot.detectDown()
  until Result
  Robot.up()
end
Robot.select(16)
for IndexOne = 1, Main.Settings.Size[1], 1 do
  repeat
	local Boolean = Robot.compare()
	if Boolean then Main.Functionality.ChopTree()
	else Robot.forward() end
	Robot.select(15)
	Boolean = Robot.compare()
  until Boolean
  
  Robot.forward()
  if IndexOne % 2 == 1 then Robot.turnRight()
  else Robot.turnLeft() end
  for Index = 1, 4, 1 do
	Robot.forward()
  end
  if IndexOne % 2 == 1 then Robot.turnRight()
  else Robot.turnLeft() end
  Robot.forward()
end