package.path = LIB or 'lib/?.lua'
local log = {}
function disableCharSpeech(p, s) log[#log + 1] = 'off ' .. p .. tostring(s) end
function enableCharSpeech(p) log[#log + 1] = 'on ' .. p end
function readMemory(a, n) assert(a == 0xC81320 and n == 2); return 8 end
local sdk, add = require 'MoonSDK', require 'MoonAdditions'
sdk.char.set_char_muted(7, true); sdk.char.set_char_muted(7, false)
assert(log[1] == 'off 7true' and log[2] == 'on 7' and add.get_current_weather() == 8)
print('modules ok')
for _, n in ipairs { 'script_name', 'script_author', 'script_version' } do _G[n] = function() end end
function getWorkingDirectory() return 'birds' end
dofile 'birds/ProjectBirds.luac'
assert(type(main) == 'function'); print('ProjectBirds loads with them')
