--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local Window <const> = require('model.ncurses.window.Window')

local setmetatable <const> = setmetatable

local mvwprintw <const> = mvwprintw
local BUTTON1_CLICKED <const> = BUTTON1_CLICKED

local Button <const> = {}
Button.__index = Button
setmetatable(Button,Window)

_ENV = Button

function Button:print()
	mvwprintw(self._windowIndex,self.printY,self.printX,self.text)
	return self
end

function Button:clicked()
	--do nothing
end


function Button:onClick(bstate)
	if self:checkIfButton1(bstate) then return self:clicked() end
	return false
end

--origin is only needed when child is a derived or sub window; otherwise can be nil
function Button:new(text,startX,startY,height,width,printX,printY,origin)
	local window <const> = setmetatable(Window.new(self,height,width,startX,startY,origin),self)
	window.text = text
	window.printX = printX
	window.printY = printY
	return window
end

return Button
