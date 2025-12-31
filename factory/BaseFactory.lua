--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local Config <const> = require('config.Config')
local Base <const> = require('model.entity.Base')

local ceil <const> = math.ceil

local BaseFactory <const> = {}
BaseFactory.__index = BaseFactory

_ENV = BaseFactory


function BaseFactory.generateBase()
	return Base:new(ceil(Config.playWidth / 2) - 2,Config.playHeight - 4)
end

return BaseFactory

