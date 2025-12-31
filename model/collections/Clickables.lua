--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]
local Collection <const> = require('model.collections.Collection')

local setmetatable <const> = setmetatable

local Clickables <const> = {}
Clickables.__index = Clickables
setmetatable(Clickables,Collection)

_ENV = Clickables

function Clickables:wnoutrefresh()
	for i=1,#self.collection,1 do
		self.collection[i]:wnoutrefresh()
	end
end

function Clickables:refresh()
	for i=1,#self.collection,1 do
		self.collection[i]:refresh()
	end
end

function Clickables:checkClicked(x,y,bstate)
	for i=1, #self.collection,1 do
		if self.collection[i]:isClicked(x,y) then
			return self.collection[i]:onClick(bstate)
		end
	end
	return false
end

function Clickables:print()
	for i=1,#self.collection,1 do
		self.collection[i]:print()
	end
end

function Clickables:new()
	return setmetatable(Collection:new(),self)
end

return Clickables
