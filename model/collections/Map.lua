--[[
This file is part of ASCII-tower-defence.
ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local setmetatable <const> = setmetatable

local Map <const> = {}
Map.__index = Map

_ENV = Map

function Map:addOrRemove(startX,startY,val)
	for y=0,2,1 do
		local yOffset <const> = startY + y
		for x=0,2,1 do
			self.map[yOffset][x + startX] = val
		end
	end
	return self
end

function Map:addTower(x,y)
	return self:addOrRemove(x,y,1)
end

function Map:remove(x,y)
	return self:addOrRemove(x,y,0)
end

function Map:checkLocationIsAvailable(startX, startY)
	for y=0,2,1 do
		local yOffset <const> = startY + y
		for x=0,2,1 do
			if self.map[yOffset][x + startX] == 1 then return false end
		end
	end
	return true
end

local function generateEmptyMap(width,height)
	local map <const> = {}
	for y=1,height,1 do
		map[y] = {}
		for x=1,width,1 do
			map[y][x] = 0
		end
	end
	return map
end

function Map:new(height,width)
	return setmetatable({map = generateEmptyMap(width,height)},self)
end

return Map
