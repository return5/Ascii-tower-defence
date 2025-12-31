--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local BoxedButton <const> = require('model.ncurses.button.BoxedButton')

require('libs.ncurses.sluacurses')

local setmetatable <const> = setmetatable

local TowerButton <const> = {}
TowerButton.__index = TowerButton
setmetatable(TowerButton,BoxedButton)

_ENV = TowerButton

function TowerButton:clicked()
	return self.text
end

function TowerButton:new(text,startX,startY,height,width)
	return setmetatable(BoxedButton:new(text,startX,startY,height,width,1,1),self)
end

return TowerButton
