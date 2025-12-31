--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local State <const> = require('model.state.State')
local TowerFactory <const> = require('factory.TowerFactory')
local WindowFactory <const> = require('factory.WindowFactory')
local BFS <const> = require('pathfinding.BFS')

require('libs.ncurses.sluacurses')

local KEY_UP <const> = KEY_UP
local KEY_LEFT <const> = KEY_LEFT
local KEY_RIGHT <const> = KEY_RIGHT
local KEY_DOWN <const> = KEY_DOWN
local KEY_ENTER <const> = KEY_ENTER

local setmetatable <const> = setmetatable

local PlaceState <const> = {}
PlaceState.__index = PlaceState
setmetatable(PlaceState,State)

_ENV = PlaceState

local start <const> = {x = 1,y = 1}

function PlaceState:print(windows,_,playerInfo,enemyInfo,baseInfo)
	windows.info:printInfo(playerInfo,enemyInfo,baseInfo)
	self.charWindow:print()
	self.charWindow:wnoutrefresh()
	return self
end

function PlaceState:createCharWindow(icon)
	self.charWindow = WindowFactory.generateCharWindow(3,3,1,1,icon)
	return self
end

function PlaceState:clearCharWindow()
	self.charWindow:borderclear()
	self.charWindow.text = " "
	self.charWindow:print()
	self.charWindow:wnoutrefresh()
	self.charWindow:delwin()
	self.charWindow = nil
	return self
end

function PlaceState:checkIfPlaceTower(states,map,towers,playerInfo,goal,enemies)
	if map:checkLocationIsAvailable(self.charWindow.startX,self.charWindow.startY) then
		map:addTower(self.charWindow.startX,self.charWindow.startY)
		local newPath <const> = BFS.bfs(map.map,start,goal)
		if not newPath then
			map:remove(self.charWindow.startX,self.charWindow.startY)
			return self
		end
		local tower <const> = TowerFactory.generateTower(self.charWindow.text,self.charWindow.startX,self.charWindow.startY)
		towers:add(tower)
		playerInfo:addRemoveMoney(-tower.cost)
		self:clearCharWindow()
		enemies:newPath(map.map,goal)
		tower:print()
		tower:wnoutrefresh()
		BFS.currentPath = newPath
		return states.normal
	end
	return self
end

function PlaceState:moveCharWindowUp()
	if self.charWindow.startY <= 1 then return self end
	self.charWindow.startY = self.charWindow.startY - 1
	return self
end

function PlaceState:moveCharWindowDown(playWindow)
	if self.charWindow.startY >= playWindow.height - 4 then return self end
	self.charWindow.startY = self.charWindow.startY + 1
	return self
end

function PlaceState:moveCharWindowLeft()
	if self.charWindow.startX <= 1 then return self end
	self.charWindow.startX = self.charWindow.startX - 1
	return self
end

function PlaceState:moveCharWindowRight(playWindow)
	if self.charWindow.startX >= playWindow.width - 4 then return self end
	self.charWindow.startX = self.charWindow.startX + 1
	return self
end

local keyTbl <const> = {
	[KEY_UP] = PlaceState.moveCharWindowUp,
	[KEY_DOWN] = PlaceState.moveCharWindowDown,
	[KEY_RIGHT] = PlaceState.moveCharWindowRight,
	[KEY_LEFT] = PlaceState.moveCharWindowLeft
}

function PlaceState:arrowInputs(windows)
	local func <const> = keyTbl[self.char]
	func(self,windows.play)
	self.charWindow:moveWindow()
	return self
end

function PlaceState:charInputs(_,states,_,map,towers,playerInfo,goal,enemies)
	if self.char == KEY_ENTER or self.char == 10 then
		 return self:checkIfPlaceTower(states,map,towers,playerInfo,goal,enemies)
	end
	self:clearCharWindow()
	return states.normal
end

function PlaceState:gameLoop(enemies,base,windows,enemyInfo,towers,playerInfo,map,states,towerButtons,goal)
	self:print(windows,map,playerInfo,enemyInfo,base)
	return self:checkInput(windows,states,towerButtons,map,towers,playerInfo,goal,enemies),true

end

function PlaceState:new()
	return setmetatable(State:new(),self)
end

return PlaceState
