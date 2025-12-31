--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local Button <const> = require('model.ncurses.button.Button')

local setmetatable <const> = setmetatable

local BoxedButton <const> = {}
BoxedButton.__index = BoxedButton
setmetatable(BoxedButton,Button)

_ENV = BoxedButton

function BoxedButton:wnoutrefresh()
	self:wborder()
	Button.wnoutrefresh(self)
	return self
end

--origin is only needed when child is a derived or sub window; otherwise can be nil
function BoxedButton:new(text,startX,startY,height,width,printX,printY,origin)
	local button <const> = setmetatable(Button.new(self,text,startX,startY,height,width,printX,printY,origin),self)
	button:wborder();
	return button
end

return BoxedButton

