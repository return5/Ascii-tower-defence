--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local BoxedWindow <const> = require('model.ncurses.window.BoxedWindow')

local setmetatable <const> = setmetatable

local CharWindow <const> = {}
CharWindow.__index = CharWindow
setmetatable(CharWindow,BoxedWindow)

_ENV = CharWindow

function CharWindow:print()
	self:mvwprintw(self.printX,self.printY,self.text)
	return self
end

function CharWindow:new(height,width,startX,startY,text)
	local window <const> = setmetatable(BoxedWindow:new(height,width,startX,startY),self)
	window.text = text
	window.printY = 1
	window.printX = 1
	return window
end

return CharWindow
