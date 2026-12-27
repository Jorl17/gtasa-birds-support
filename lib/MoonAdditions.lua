-- App Recipes replacement for MoonAdditions, version 1.0.0.
-- Contains only the function that Project Birds 2.0 calls.
local OLD_WEATHER_TYPE = 0xC81320 -- CWeather::OldWeatherType, GTA San Andreas 1.0 US

local M = {}

-- Return the number of the current weather.
function M.get_current_weather()
    return readMemory(OLD_WEATHER_TYPE, 2, false)
end

return M
