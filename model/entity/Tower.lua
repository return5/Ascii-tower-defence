--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local Entity <const> = require('model.entity.Entity')
local WeaponFactory <const> = require('factory.WeaponFactory')
local TowerCharFactory <const> = require('factory.TowerCharFactory')

local setmetatable <const> = setmetatable
local ceil <const> = math.ceil

local Tower <const> = {}
Tower.__index = Tower

setmetatable(Tower,Entity)

_ENV = Tower

function Tower:update(dt,enemies,player)
	self.weapon:update(dt,enemies,player)
	return self
end

function Tower:print()
	self.window:print()
	return self
end

function Tower:wnoutrefresh()
	self.window:wborder()
	self.window:wnoutrefresh()
	return self
end

function Tower:refresh()
	self.window:refresh()
	return self
end

function Tower:isClicked(x,y)
	return self.window:isClicked(x,y)
end

function Tower:onClick()
	return self
end

function Tower:deleteWeapon()
	self.weapon = nil
	return self
end

function Tower:deleteWindow()
	self.window:borderclear()
	self.window:clear()
	self.window:refresh()
--	self.window:delwin()
	return self
end

function Tower:kills()
	return self.weapon.kills
end

function Tower:getText()
	return self.weapon:getText()
end

function Tower:new(x,y,cost,icon)
	local tower <const> = setmetatable(Entity:new(x,y,icon),self)
	tower.weapon = WeaponFactory.generateWeapon(x,y,icon)
	tower.window = TowerCharFactory.generateTowerChar(icon,x,y)
	tower.cost = cost
	tower.value = ceil(tower.cost / 2)
	return tower
end

return Tower
