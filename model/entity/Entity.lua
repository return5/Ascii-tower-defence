--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local setmetatable <const> = setmetatable

local Entity <const> = {}
Entity.__index = Entity

_ENV = Entity

--override in child class
function Entity:update()
	--do nothing.
	return self
end

function Entity:new(x,y,icon)
	return setmetatable({x = x, y = y, prevX = x, prevY = y, icon = icon},self)
end

return Entity
