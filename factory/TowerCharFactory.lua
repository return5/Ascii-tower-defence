--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]
local TowerChar <const> = require('model.ncurses.button.TowerCharIcon')

local TowerCharFactory <const> = {}
TowerCharFactory.__index = TowerCharFactory

_ENV = TowerCharFactory

function TowerCharFactory.generateTowerChar(char,x,y)
	return TowerChar:new(char,x,y)
end

return TowerCharFactory
