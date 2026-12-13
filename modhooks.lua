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

-- Use the key saved in the mod options when the framework exposes it.
-- Falls back to F8 when there is no value or the option API is different.
local function _bound_key()
	if type(module.get_option) == "function" then
		local ok, val = pcall(function() return module:get_option("gsb_toggle_gui") end)
		if ok then
			if type(val) == "string" and val ~= "" then return val end
			if type(val) == "table" then
				local k = val.key or val.value or val.key_name
				if type(k) == "string" and k ~= "" then return k end
			end
		end
	end
	return "f8"
end

module:hook("OnKeyPressed", "gsb_toggle_gui", _bound_key(), "GAME", function()
	local gui = _ensure_gui_loaded()
	if not (gui and type(gui.toggle) == "function") then return end
	-- A GUI error must not leave the mouse pointer or the controller locked.
	local ok = pcall(function() gui:toggle() end)
	if not ok then
		gui._visible = false
		if type(gui.release_input) == "function" then
			pcall(function() gui:release_input() end)
		end
		if type(gui._destroy_workspace) == "function" then
			pcall(function() gui:_destroy_workspace() end)
		end
	end
end)
