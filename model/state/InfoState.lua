--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local State <const> = require('model.state.State')
local SellButton <const> = require('model.ncurses.button.SellButton')

local setmetatable <const> = setmetatable

local InfoState <const> = {}
InfoState.__index = InfoState
setmetatable(InfoState,State)

_ENV = InfoState

function InfoState:createTowerInfo(windows,tower)
	windows.info:clear()
	windows.info:mvwprintw(1,1,"tower: " .. tower.icon)
	windows.info:mvwprintw(1,2,tower:getText())
	local text <const> = "sell: $" .. tower.value
	local infoStartY <const>,infoStartX <const> = windows.info:getbegyx()
	self.sellWindow = SellButton:new(text,infoStartX + 1,infoStartY + 3,3,#text + 2,1,1,tower)
	windows.info:wnoutrefresh()
	self.sellWindow:print()
	self.sellWindow:wnoutrefresh()
	return self
end

function InfoState:sellTower(tower,map,towers,playerInfo)
	tower:deleteWeapon()
	tower:deleteWindow()
	playerInfo:addRemoveMoney(tower.value)
	map:remove(tower.x,tower.y)
	towers:remove(tower)
	return self
end

function InfoState:mouseInputs(windows,states,towerButtons,map,towers,playerInfo)
	if self:checkIfLeftClick(windows.global) then
		if self.sellWindow:isClicked(self.mouseX,self.mouseY) then self:sellTower(self.sellWindow:onClick(),map,towers,playerInfo) end
		windows.info:clear()
		windows.info:wnoutrefresh()
		return states.normal
	end
	return self
end

function InfoState:new()
	return setmetatable(State:new(),self)
end

return InfoState
