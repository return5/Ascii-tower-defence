--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local Enemy <const> = require('model.entity.Enemy')

local min <const> = math.min
local random <const> = math.random

local EnemyFactory <const> = {}
EnemyFactory.__index = EnemyFactory

_ENV = EnemyFactory


function EnemyFactory.checkProbability(timeSinceLastCreated)
	return min(0.001 * timeSinceLastCreated,1) > random()
end

local enemies <const> = {
	function() return Enemy:new(1,1,"^",10,6,5,25,40) end,
	function() return Enemy:new(1,1,"*",5,10,5,15,25) end,
	function() return Enemy:new(1,1,"~",20,3,15,25,65) end,
}

function EnemyFactory.generateEnemy(enemyInfo)
	if enemyInfo:canMakeEnemy() and EnemyFactory.checkProbability(enemyInfo.timeSinceLastCreated) then
		local index <const> = random(1,#enemies)
		return enemies[index]()
	end
	return false
end

return EnemyFactory

