--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local Weapon <const> = require('model.entity.weapon.Weapon')

local ShootingWeapon <const> = {}
ShootingWeapon.__index = ShootingWeapon

local setmetatable <const> = setmetatable

setmetatable(ShootingWeapon,Weapon)

_ENV = ShootingWeapon

function ShootingWeapon:getText()
	return "kills: " .. self.kills
end

function ShootingWeapon:checkIfTargetIsAlive()
	return self.target and self.target:isAlive()
end

function ShootingWeapon:checkTargetInRange()
	return self:checkRange(self.target.printX,self.target.printY)
end

function ShootingWeapon:update(dt,enemies,player)
	if self:checkInterval(dt) then
		if not self:checkIfTargetIsAlive() or not self:checkTargetInRange() then self:findEnemyTarget(enemies) end
		if self.target then return self:fire(player) end
	end
	return self
end

function ShootingWeapon:fire(player)
	self.target:applyDamage(self.damage)
	self.interval = 0
	if not self.target:isAlive() then
		player:addRemoveScore(self.target.score)
		player:addRemoveMoney(self.target.money)
		player:addKill(1)
		self.kills = self.kills + 1
	end
	return self
end

function ShootingWeapon:new(x,y,icon,damage,range,fireRate)
	return setmetatable(Weapon:new(x,y,icon,damage,range,fireRate),self)
end

return ShootingWeapon
