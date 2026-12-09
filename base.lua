local module = DMod:new("gui_soundboard", {
	abbr = "gsb",
	name = "GUI Soundboard",
	author = "DDOSBOX",
	version = "1.0",
	description = {
		english = "In-game GUI Soundboard with search, categories, voice switcher, and lobby playback."
	}
})

module:add_localization_string("mod_gsb_toggle_gui", { english = "Open / Close Soundboard GUI" })
module:add_localization_string("mod_gsb_toggle_gui_help", { english = "Opens the visual soundboard window with mouse cursor and search." })

module:register_include("soundboard_gui")
module:register_include("modhooks")
module:register_include("modoptions", { type = "menu_options", lazy_load = true })

return module
