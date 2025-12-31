--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local Entity <const> = require('model.entity.Entity')
local BoxedWindow <const> = require('model.ncurses.window.BoxedWindow')

local setmetatable <const> = setmetatable

local Base <const> = {}
Base.__index = Base
setmetatable(Base,Entity)

_ENV = Base

function Base:damageHealth(val)
	self.health = self.health - val
	return self
end

function Base:print()
	self.window:refresh()
end

function Base:isDead()
	return self.health <= 0
end

function Base:new(x,y)
	local base <const> = setmetatable(Entity:new(x,y," "),self)
	base.window = BoxedWindow:new(3,3,x,y)
	base.health = 100
	return base
end

return Base
