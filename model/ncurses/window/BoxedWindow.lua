--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local Window <const> = require('model.ncurses.window.Window')

local setmetatable <const> = setmetatable
local clearKeepBorder <const> = clearKeepBorder

local BoxedWindow <const> = {}
BoxedWindow.__index = BoxedWindow

setmetatable(BoxedWindow,Window)

_ENV = BoxedWindow

function BoxedWindow:clear()
	clearKeepBorder(self._windowIndex,self.height,self.width)
	return self
end

function BoxedWindow:moveWindow()
	self:borderclear()
	Window.moveWindow(self)
	self:wborder()
	return self
end

--origin is only needed when child is a derived or sub window; otherwise can be nil
function BoxedWindow:new(height,width,startX,startY,origin)
	local window <const> = setmetatable(Window.new(self,height,width,startX,startY,origin),self)
	window:wborder()
	return window
end

return BoxedWindow
