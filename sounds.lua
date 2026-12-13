-- Compatibility stub, on purpose empty.
--
-- An older copy of this file defined a second STATIC_CATEGORIES / VOICES table
-- for SoundboardGUI. When both files were loaded, the last one won: the
-- "[Green Bridge] Bridge Explosion" and "Giant Voice" entries disappeared and
-- the GUI state was reset. The single source of truth is soundboard_gui.lua.
-- Keep this file only so an old include does not fail.

SoundboardGUI = SoundboardGUI or {}

return SoundboardGUI
