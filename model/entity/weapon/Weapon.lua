--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local Entity <const> = require('model.entity.Entity')


local Weapon <const> = {}
Weapon.__index = Weapon

local setmetatable <const> = setmetatable

setmetatable(Weapon,Entity)

_ENV = Weapon


function Weapon:update()
	return self
end

function Weapon:getText()
	return ""
end

function Weapon:findEnemyTarget(enemies)
	local enemiesArr <const> = enemies.collection
	for i=1,#enemiesArr,1 do
		local enemyX <const> = enemiesArr[i].printX
		local enemyY <const> = enemiesArr[i].printY
		if self:checkRange(enemyX,enemyY) then
			self.target = enemiesArr[i]
			return self
		end
	end
	self.target = nil
	return self
end

function Weapon:checkRange(x,y)
	local distX <const> = self.x - x
	local distY <const> = self.y - y
	local sqrX <const> = distX * distX
	local sqrY <const> = distY * distY
	return (sqrX + sqrY) <= self.sqrRange
end

function Weapon:fire()
	return self
end

function Weapon:checkInterval(dt)
	self.interval = self.interval + dt
	return self.interval >= self.fireRate
end

function Weapon:getKills()
	return self.kills
end

function Weapon:new(x,y,icon,damage,range,fireRate)
	local weapon <const> = setmetatable(Entity:new(x,y,icon),self)
	weapon.damage = damage
	weapon.range = range
	weapon.sqrRange = range * range
	weapon.fireRate = fireRate
	weapon.kills = 0
	weapon.interval = 100
	weapon.target = nil
	return weapon
end

return Weapon
