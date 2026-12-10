local module = DorHUD:module("gui_soundboard")

local function _ensure_gui_loaded()
	local gui = rawget(_G, "SoundboardGUI")
	if gui and type(gui.toggle) == "function" then
		return gui
	end
	if type(module.require) == "function" then
		pcall(function() module:require("soundboard_gui") end)
	end
	gui = rawget(_G, "SoundboardGUI")
	if gui and type(gui.toggle) == "function" then
		return gui
	end
	if type(require) == "function" then
		for _, path in ipairs({
			"mods/gui_soundboard/soundboard_gui",
			"mods/gui_soundboard-main/soundboard_gui",
			"soundboard_gui"
		}) do
			pcall(function() require(path) end)
			gui = rawget(_G, "SoundboardGUI")
			if gui and type(gui.toggle) == "function" then
				return gui
			end
		end
	end
	return rawget(_G, "SoundboardGUI")
end

module:hook("OnKeyPressed", "gsb_toggle_gui", "f8", "GAME", function()
	local gui = _ensure_gui_loaded()
	if gui and type(gui.toggle) == "function" then
		gui:toggle()
	end
end)
