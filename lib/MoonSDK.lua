-- App Recipes replacement for MoonSDK, version 1.0.0.
-- Contains only the function that Project Birds 2.0 calls.
local char = {}

-- Stop a character from speaking, or let it speak again when `muted` is false.
function char.set_char_muted(ped, muted)
    if muted then
        disableCharSpeech(ped, true)
    else
        enableCharSpeech(ped)
    end
end

return { char = char }
