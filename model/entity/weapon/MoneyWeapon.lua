--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local Weapon <const> = require('model.entity.weapon.Weapon')

local MoneyWeapon <const> = {}
MoneyWeapon.__index = MoneyWeapon

local setmetatable <const> = setmetatable

setmetatable(MoneyWeapon,Weapon)

_ENV = MoneyWeapon

function MoneyWeapon:getText()
	return "generated: $" .. self.moneyGenerated
end

function MoneyWeapon:update(dt,_,playerInfo)
	if self:checkInterval(dt) then
		self:fire(playerInfo)
	end
	return self
end

function MoneyWeapon:fire(playerInfo)
	self.interval = 0
	self.moneyGenerated = self.moneyGenerated + self.money
	playerInfo:addRemoveMoney(self.money)
	return self
end

function MoneyWeapon:new(x,y,icon)
	local weapon <const> = setmetatable(Weapon:new(x,y,icon,0,0,2),self)
	weapon.moneyGenerated = 0
	weapon.money = 15
	return weapon
end

return MoneyWeapon
