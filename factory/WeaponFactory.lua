--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local Weapon <const> = require('model.entity.weapon.Weapon')
local ShootingWeapon <const> = require('model.entity.weapon.ShootingWeapon')
local MoneyWeapon <const> = require('model.entity.weapon.MoneyWeapon')

local WeaponFactory <const> = {}
WeaponFactory.__index = WeaponFactory

_ENV = WeaponFactory

local weaponsChars <const> = {
	['@'] = function(x,y,icon) return ShootingWeapon:new(x,y,icon,3,6,1) end,
	['#'] = function (x,y,icon) return Weapon:new(x,y,icon,0,0,0) end,
	['$'] = function(x,y,icon) return MoneyWeapon:new(x,y,icon) end,
	['&'] = function(x,y,icon) return ShootingWeapon:new(x,y,icon,1,5,0.2) end,
	['H'] = function(x,y,icon) return ShootingWeapon:new(x,y,icon,8,4,0.6) end,
	['P'] = function(x,y,icon) return ShootingWeapon:new(x,y,icon,5,10,0.8) end,
}

function WeaponFactory.generateWeapon(x,y,char)
	return weaponsChars[char](x,y,char)
end

return WeaponFactory
