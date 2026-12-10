local module = DMod:new("gui_soundboard", {
	abbr = "gsb",
	name = "GUI Soundboard",
	priority = 670,
	author = "DDOSBOX",
	version = "1.0.8",
	categories = "Communication",
	description = {
		english = "In-game soundboard GUI with heist-aware lines, SFX, and voice selection."
	}
})

module:hook_post_require("lib/managers/menumanager", "soundboard_gui")
module:hook_post_require("lib/network/base/networkpeer", "soundboard_gui")
module:hook_post_require("lib/managers/hudmanager", "soundboard_gui")

local function _add_localization_string(data, language)
	for str_id, text in pairs(data) do
		local loc_data = {}
		loc_data[language] = text
		module:add_localization_string(str_id, loc_data)
	end
end

_add_localization_string({
	mod_gsb_toggle_gui = "Toggle Soundboard GUI",
	mod_gsb_toggle_gui_help = "Open or close the GUI Soundboard window"
}, "english")

module:register_include("modoptions", { type = "menu_options" })
module:register_include("modhooks")

return module
