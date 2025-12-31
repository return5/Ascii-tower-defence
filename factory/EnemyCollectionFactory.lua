--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local Enemies <const> = require('model.collections.Enemies')
local EnemyInfo <const> = require('model.info.EnemyInfo')

local EnemyCollectionFactory <const> = {}
EnemyCollectionFactory.__index = EnemyCollectionFactory

_ENV = EnemyCollectionFactory

function EnemyCollectionFactory.generateEnemiesCollection(enemyInfo)
	return Enemies:new(enemyInfo)
end


function EnemyCollectionFactory.generateEnemyInfo()
	return EnemyInfo:new(100)
end

return EnemyCollectionFactory

