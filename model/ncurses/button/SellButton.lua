--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local BoxedButton <const> = require('model.ncurses.button.BoxedButton')

local setmetatable <const> = setmetatable

local SellButton <const> = {}
SellButton.__index = SellButton
setmetatable(SellButton,BoxedButton)

_ENV = SellButton

function SellButton:onClick()
	return self.tower
end

--origin is only needed when child is a derived or sub window; otherwise can be nil
function SellButton:new(text,startX,startY,height,width,printX,printY,tower,origin)
	local button <const> = setmetatable(BoxedButton.new(self,text,startX,startY,height,width,printX,printY,origin),self)
	button.tower = tower
	return button
end

return SellButton

