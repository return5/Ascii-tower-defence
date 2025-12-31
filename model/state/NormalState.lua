--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local TowerFactory <const> = require('factory.TowerFactory')
local State <const> = require('model.state.State')

local setmetatable <const> = setmetatable

local NormalState <const> = {}
NormalState.__index = NormalState
setmetatable(NormalState,State)

_ENV = NormalState

function NormalState:print(windows,_,playerInfo,enemyInfo,base)
	windows.info:printInfo(playerInfo,enemyInfo,base)
	return self
end

function NormalState:mouseInputs(windows,states,towerButtons,_,towers,playerInfo)
	if self:checkIfLeftClick(windows.global) then
		local towerChar <const> = towerButtons:checkClicked(self.mouseX,self.mouseY,self.bstate)
		if towerChar and playerInfo:canAffordTower(TowerFactory.getCost(towerChar)) then states.place:createCharWindow(towerChar); return states.place end
		local towerInfo <const> = towers:checkClicked(self.mouseX,self.mouseY,self.bstate)
		if towerInfo then states.info:createTowerInfo(windows,towerInfo); return states.info end
	end
	return self
end

function NormalState:new()
	return setmetatable(State:new(),self)
end

return NormalState
