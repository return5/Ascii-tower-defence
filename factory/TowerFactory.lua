--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local Tower <const> = require('model.entity.Tower')
local WeaponFactory <const> = require('factory.WeaponFactory')

local TowerFactory <const> = {}
TowerFactory.__index = TowerFactory

_ENV = TowerFactory

local towerCost <const> = {
	['@'] = 100,
	['#'] = 10,
	['$'] = 150,
	['&'] = 125,
	['H'] = 150,
	['P'] = 175,
}

function TowerFactory.getCost(char)
	return towerCost[char]
end

local towers <const> = {
	['@'] = function(x,y) return Tower:new(x,y,TowerFactory.getCost('@'),'@',WeaponFactory.generateWeapon(x,y,'@')) end,
	['#'] = function(x,y) return Tower:new(x,y,TowerFactory.getCost('#'),'#',WeaponFactory.generateWeapon(x,y,'#')) end,
	['$'] = function(x,y) return Tower:new(x,y,TowerFactory.getCost('$'),'$',WeaponFactory.generateWeapon(x,y,'$')) end,
	['&'] = function(x,y) return Tower:new(x,y,TowerFactory.getCost('&'),'&',WeaponFactory.generateWeapon(x,y,'&')) end,
	['H'] = function(x,y) return Tower:new(x,y,TowerFactory.getCost('H'),'H',WeaponFactory.generateWeapon(x,y,'H')) end,
	['P'] = function(x,y) return Tower:new(x,y,TowerFactory.getCost('P'),'P',WeaponFactory.generateWeapon(x,y,'P')) end,
}

function TowerFactory.generateTower(char,x,y)
	return towers[char](x,y)
end

return TowerFactory
