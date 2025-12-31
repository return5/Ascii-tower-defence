--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local BoxedWindow <const> = require('model.ncurses.window.BoxedWindow')

local setmetatable <const> = setmetatable

local InfoWindow <const> = {}
InfoWindow.__index = InfoWindow

setmetatable(InfoWindow,BoxedWindow)

_ENV = InfoWindow

function InfoWindow:printInfo(playerInfo,enemyInfo,baseInfo)
	self:clear()
	self:mvwprintw(1,1,"score: " .. playerInfo.score)
	self:mvwprintw(1,2,"kills: " .. playerInfo.kills)
	self:mvwprintw(1,3,"money: " .. playerInfo.money)
	self:mvwprintw(1,4,"enemies: " .. enemyInfo.current)
	self:mvwprintw(1,5,"left: " .. enemyInfo.total + enemyInfo.current)
	self:mvwprintw(1,6,"base: " .. baseInfo.health)
	self:wnoutrefresh()
	return self
end

function InfoWindow:new(height,width,startX,startY)
	local window <const> = setmetatable(BoxedWindow.new(self,height,width,startX,startY),InfoWindow)
	window:wborder()
	return window
end

return InfoWindow
