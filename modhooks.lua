local module = DorHUD:module("gui_soundboard")

module:hook("OnKeyPressed", "gsb_toggle_gui", nil, "ANY", function()
	if SoundboardGUI then
		SoundboardGUI:toggle()
	end
end)
