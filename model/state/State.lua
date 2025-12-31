--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local setmetatable <const> = setmetatable

require('libs.ncurses.sluacurses')

local KEY_UP <const> = KEY_UP
local KEY_LEFT <const> = KEY_LEFT
local KEY_RIGHT <const> = KEY_RIGHT
local KEY_DOWN <const> = KEY_DOWN

local State <const> = {}
State.__index = State

_ENV = State

function State:print()
	return self
end

function State:checkIfLeftClick(global)
	return global:checkIfLeftClick(self.bstate)
end

function State:arrowInputs()
	return self
end

function State:charInputs()
	return self
end

function State:mouseInputs()
	return self
end

function State:doNothingInput()
	return self
end
local keyTbl <const> = {
	[KEY_UP] = true,
	[KEY_DOWN] = true,
	[KEY_RIGHT] = true,
	[KEY_LEFT] = true
}

function State:checkInput(windows,states,towerButtons,map,towers,playerInfo,goal,enemies)
	local x <const>, y <const>, bstate <const> = windows.global:getCh()
	if x == windows.global:getERR() then return self:doNothingInput() end
	if bstate ~= nil then
		self.mouseX = x
		self.mouseY = y
		self.bstate = bstate
		return self:mouseInputs(windows,states,towerButtons,map,towers,playerInfo)
	end
	self.char = x
	if keyTbl[x] then return self:arrowInputs(windows,states,towerButtons,map,towers) end
	return self:charInputs(windows,states,towerButtons,map,towers,playerInfo,goal,enemies)
end

function State:gameLoop(enemies,base,windows,enemyInfo,towers,playerInfo,map,states,towerButtons,goal,dt)
	enemies:generateEnemy(dt)
	enemies:checkIfReachedBase(base,windows.play,enemyInfo)
	if base:isDead() then return self,false end
	towers:update(dt,enemies,playerInfo)
	enemies:checkIfDead(enemyInfo,windows.play)
	enemies:update(dt,base)
	enemies:print(windows.play)
	windows.play:wnoutrefresh()
	self:print(windows,map,playerInfo,enemyInfo,base)
	return self:checkInput(windows,states,towerButtons,map,towers,playerInfo,goal,enemies), true
end

--should be overridden in child classes
function State:print()
	--do nothing
	return self
end

function State:new()
	return setmetatable({},self)
end

return State
