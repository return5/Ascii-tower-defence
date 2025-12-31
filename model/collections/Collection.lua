--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local setmetatable <const> = setmetatable
local remove <const> = table.remove

local Collections <const> = {}
Collections.__index = Collections

_ENV = Collections

function Collections:update(dt,enemies,player)
	for i=1,#self.collection,1 do
		self.collection[i]:update(dt,enemies,player)
	end
	return self
end

function Collections:remove(toRemove)
	for i=1,#self.collection,1 do
		if self.collection[i] == toRemove then
			remove(self.collection,i)
			return true
		end
	end
	return false
end

function Collections:add(clickable)
	self.collection[#self.collection + 1] = clickable
	return self
end

function Collections:new()
	return setmetatable({collection = {}},self)
end

return Collections
