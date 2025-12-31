--[[
    This file is part of ASCII-tower-defence.
    ASCII-tower-defence is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, version 3 of the License only.
    ASCII-tower-defence is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
    You should have received a copy of the GNU Affero General Public License along with ASCII-tower-defence. If not, see <https://www.gnu.org/licenses/>.
--]]

local NormalState <const> = require('model.state.NormalState')
local InfoState <const> = require('model.state.InfoState')
local PlaceState <const> = require('model.state.PlaceState')

local StateFactory <const> = {}
StateFactory.__index = StateFactory

_ENV = StateFactory

function StateFactory.generateStates()
	return {normal = NormalState:new(), info = InfoState:new(), place = PlaceState:new()}
end

return StateFactory

