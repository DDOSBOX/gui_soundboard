SoundboardGUI = SoundboardGUI or {}

-- base.lua requires this file from three hooks (menumanager, networkpeer,
-- hudmanager). A second load must not reset live state (open workspace,
-- search text, selected category) or rebuild the static tables.
if SoundboardGUI._gsb_loaded then return SoundboardGUI end
SoundboardGUI._gsb_loaded = true

SoundboardGUI.STATIC_CATEGORIES = SoundboardGUI.STATIC_CATEGORIES or {
	{ name = "CUSTOM / SPECIAL", mode = "sfx", items = {
		{
			ids = {
				"Play_hos_witch_scream", "Play_hos_witch_startled", "Play_hos_witch_attack", "Play_hos_witch_anger",
				"Play_l4d_witch_scream", "Play_l4d_witch_startled", "Play_l4d_witch_attack", "Play_l4d_witch_anger",
				"hos_witch_scream", "hos_witch_startled", "hos_witch_attack", "hos_witch_anger",
				"l4d_witch_scream", "l4d_witch_startled", "l4d_witch_attack", "l4d_witch_anger",
				"witch_scream", "witch_startled", "witch_attack", "witch_anger", "witch_rage",
				"Play_witch_scream", "Play_witch_startled", "Play_witch_attack"
			},
			id = "Play_hos_witch_scream",
			auto_match = { "witch", "l4d" },
			name = "[No Mercy] Witch Scream (Startled)",
			mode = "sfx",
			map_hint = "No Mercy"
		},
		{
			ids = {
				"Play_hos_witch_cry", "Play_hos_witch_idle", "Play_hos_witch_sob",
				"Play_l4d_witch_cry", "Play_l4d_witch_idle",
				"hos_witch_cry", "hos_witch_idle",
				"l4d_witch_cry", "l4d_witch_idle",
				"witch_cry", "witch_idle", "Play_witch_cry"
			},
			id = "Play_hos_witch_cry",
			auto_match = { "witch_cry", "witch_idle", "cry" },
			name = "[No Mercy] Witch Cry (Loop)",
			mode = "sfx",
			map_hint = "No Mercy"
		},
		{
			ids = {
				"party_music", "dia_party_music", "music_party", "club_music",
				"disco_music", "dance_music", "dia_dancefloor", "i_will_give_you_my_all",
				"Play_party_music", "Play_dia_party_music"
			},
			id = "party_music",
			auto_match = { "party", "dance", "club", "disco", "music" },
			name = "[Diamond Heist] Dancefloor Music",
			mode = "sfx",
			map_hint = "Diamond Heist"
		},
		{
			ids = {
				"Play_bridge_explosion", "bridge_explosion", "bri_bridge_explosion", "bri_explode",
				"Play_bri_explode", "Play_explosion"
			},
			id = "Play_bridge_explosion",
			auto_match = { "bridge", "explode", "explosion", "detonate", "collapse", "demo" },
			name = "[Green Bridge] Bridge Explosion",
			mode = "sfx",
			map_hint = "Green Bridge"
		},
		{
			ids = {
				"Play_giant_talk", "Play_giant_help", "Play_giant_thank",
				"giant_talk", "giant_help", "giant_thank",
				"Play_bri_giant", "bri_giant", "Play_chinese_prisoner", "chinese_prisoner"
			},
			id = "Play_giant_talk",
			auto_match = { "giant", "chinese", "prisoner", "escort" },
			name = "[Green Bridge] Giant Voice (Talk / Escort)",
			mode = "sfx",
			map_hint = "Green Bridge"
		},
		{
			ids = {
				"Play_giant_scream", "Play_giant_down", "Play_giant_pain", "Play_giant_cuffed",
				"giant_scream", "giant_down", "giant_pain", "giant_cuffed"
			},
			id = "Play_giant_scream",
			auto_match = { "giant", "prisoner", "scream", "pain", "cuff" },
			name = "[Green Bridge] Giant Voice (Scream / Down)",
			mode = "sfx",
			map_hint = "Green Bridge"
		},
	}},
	{ name = "HEISTERS (ALL HEAR)", mode = "say", items = {
		{ id = "a01x_any", name = "Let's do this!" }, { id = "g90", name = "Fight on, lads!" },
		{ id = "g29", name = "Swearing" }, { id = "g60", name = "Devastated swearing" },
		{ id = "s05x_sin", name = "Thanks" }, { id = "f21x_sin", name = "Follow me" },
		{ id = "f11e_plu", name = "Somebody help me" }, { id = "g80x_plu", name = "Need a Medic Bag" },
		{ id = "g81x_plu", name = "Need an Ammo Bag" }, { id = "s02x_plu", name = "Medic Bag here" },
		{ id = "s01x_plu", name = "Ammo Bag here" }, { id = "s07x_sin", name = "*Tasing gurgle / scream*" },
		{ id = "g43x_any", name = "*Bleedout / Down scream*" }, { id = "s09c", name = "Bot Revive (3rd down)" },
		{ id = "f02b_sin", name = "Down, you fucking hear me!" }, { id = "f07b_sin", name = "Out of the line of fire!" },
		{ id = "f30x_any", name = "Spot: Bulldozer!" }, { id = "f31x_any", name = "Spot: Shield!" },
		{ id = "f32x_any", name = "Spot: Taser!" }, { id = "f33x_any", name = "Spot: Cloaker!" },
		{ id = "f34x_any", name = "Spot: Sniper!" }, { id = "g17", name = "Can't stay, let's GTFO!" },
		{ id = "g22", name = "This drill sucks" }, { id = "g24", name = "Victory cheers!" },
		{ id = "g26", name = "Use your cable ties" }, { id = "g27", name = "No civilian casualties" },
		{ id = "g50", name = "Assault incoming" }, { id = "g68", name = "We're overrun!" },
		{ id = "g70", name = "Cops on the scene" }, { id = "i01x_any", name = "Whisper: Come on..." },
		{ id = "s20x_sin", name = "Cuffed, I'll lockpick" }, { id = "s21x_sin", name = "Cuffs off, I'm free" },
		{ id = "s32x_sin", name = "Out of cable ties" }, { id = "s40x_sin", name = "Last trip mine" },
		{ id = "e02x_sin", name = "[Wolf] Don't stop, get up!" }, { id = "s11x_sin", name = "[Wolf] Keep me covered!" },
		{ id = "s11x_plu", name = "[Wolf] Got my back?" },
		{ id = "s05b_sin", name = "[Hox] Would've died" }, { id = "s05a_sin", name = "[Hox] Patch me up" },
	}},
	{ name = "HEIST QUOTES (ALL)", mode = "say", items = {
		{ id = "fwb_80", name = "[FWB] This is a robbery!" }, { id = "fwb_75", name = "[FWB] Lot of money!" },
		{ id = "fwb_03", name = "[FWB] Give me keycard" }, { id = "fwb_12", name = "[FWB] Blow the wall!" },
		{ id = "fwb_34", name = "[FWB] Thermite burning!" }, { id = "fwb_51", name = "[FWB] Vault is open!", mode = "sfx" },
		{ id = "str_40", name = "[STR] Shut the fuck up Matt!" }, { id = "str_18", name = "[STR] Get the fuck out Matt!" },
		{ id = "str_21", name = "[STR] Burn, burn! (BBQ)" }, { id = "str_31", name = "[STR] You piece of shit!" },
		{ id = "str_05", name = "[STR] Keep moving!" }, { id = "str_50", name = "[STR] Chopper is here!" },
		{ id = "apa_21", name = "[APA] Greet Gangsters: Hey, sup?" }, { id = "apa_02", name = "[APA] Hey guys / Greeting" },
		{ id = "apa_12", name = "[APA] Looking for Chavez" }, { id = "apa_39", name = "[APA] Clear the roof!" },
		{ id = "apa_29", name = "[APA] Burn this place!" }, { id = "apa_10", name = "[APA] Saw the door!" }, { id = "bri_12", name = "[BRI] Oh no! No no no!" },
		{ id = "bri_24", name = "[BRI] How about weather?" }, { id = "bri_50", name = "[BRI] Scuba time! Dive!" },
		{ id = "bri_08", name = "[BRI] Convoy hit!" }, { id = "bri_33", name = "[BRI] Light the flare!" },
		{ id = "dia_45", name = "[DIA] Fuck, seen us!" }, { id = "dia_23", name = "[DIA] Come to daddy" },
		{ id = "dia_80", name = "[DIA] Don't push button!!" }, { id = "dia_85", name = "[DIA] My precious..." },
		{ id = "dia_12", name = "[DIA] Party crashers!" }, { id = "dia_60", name = "[DIA] Big diamond!" },
		{ id = "slh_35", name = "[SLH] Holy shit! Load up!" }, { id = "slh_15", name = "[SLH] Murkies!" },
		{ id = "slh_04", name = "[SLH] Ambush!" }, { id = "slh_22", name = "[SLH] Hook the safe!" },
		{ id = "cft_02", name = "[CFT] Hi Mitchell / BBQ" }, { id = "cft_01", name = "[CFT] He's barbecuing" },
		{ id = "cft_37", name = "[CFT] Garden Hose Joke" }, { id = "cft_29", name = "[CFT] Payday!" },
		{ id = "cft_26", name = "[CFT] Wolf FUCK!!" }, { id = "cft_14", name = "[CFT] Printing plates!" },
		{ id = "und_18", name = "[UND] Codes!" }, { id = "und_39", name = "[UND] Hookers and blow" },
		{ id = "und_40", name = "[UND] Waaahooo!!" }, { id = "und_07", name = "[UND] Taxman is here!" },
		{ id = "hos_06", name = "[HOS] *Cough* Throat" }, { id = "hos_02", name = "[HOS] BRACE FOR IMPACT!" },
		{ id = "hos_15", name = "[HOS] Elevator moving!" }, { id = "hos_30", name = "[HOS] Blood sample!" },
	}},
	{ name = "BAIN (MOD/LOCAL)", mode = "sfx", items = {
		{ id = "Play_ban_p01", name = "Point of No Return" }, { id = "Play_ban_b10", name = "Tough assault" },
		{ id = "Play_ban_b11", name = "Good assault" }, { id = "Play_ban_b12", name = "Great assault!" },
		{ id = "Play_ban_c01", name = "Watch your background" }, { id = "Play_ban_c02", name = "Don't shoot civilians" },
		{ id = "Play_ban_c03", name = "You're going postal!" }, { id = "Play_ban_q01a", name = "Dallas is down!" },
		{ id = "Play_ban_q01b", name = "Chains is in a pickle!" }, { id = "Play_ban_q01c", name = "Wolf knocked down!" },
		{ id = "Play_ban_q01d", name = "Hoxton's in trouble!" }, { id = "Play_ban_q02a", name = "Dallas is back!" },
		{ id = "Play_ban_q02b", name = "Chains is back!" }, { id = "Play_ban_q02c", name = "Wolf is back!" },
		{ id = "Play_ban_q02d", name = "Hoxton is back!" }, { id = "Play_ban_h02", name = "Hostage trade" },
		{ id = "Play_ban_h02a", name = "Trade Dallas" }, { id = "Play_ban_h02b", name = "Trade Chains" },
		{ id = "Play_ban_h02c", name = "Trade Wolf" }, { id = "Play_ban_h02d", name = "Trade Hoxton" },
		{ id = "Play_ban_d01", name = "Hacking device jammed" }, { id = "Play_ban_s04", name = "Cloakers sent in" },
		{ id = "Play_ban_s05", name = "Special units deployed" }, { id = "Play_ban_g01", name = "Guys, get moving!" },
		{ id = "Play_ban_g02", name = "Keep it up!" }, { id = "Play_ban_r01", name = "Assault is over" },
	}},
	{ name = "SPECIALS & COPS", mode = "sfx", items = {
		{ id = "shield_identification", name = "Shield Entrance SFX" }, { id = "taser_charge", name = "Taser Charging SFX" },
		{ id = "taser_shock", name = "Taser Shock SFX" }, { id = "cloaker_detect_mono", name = "Cloaker Charge Whine!" },
		{ id = "cloaker_detect_stop", name = "Cloaker Whine Stop" }, { id = "clk_punch_3rd_person_3p", name = "Cloaker Kick SFX" },
		{ id = "bdz_c01x_plu", name = "Bulldozer Contact" }, { id = "bdz_visor_break", name = "Dozer Visor Break" },
		{ id = "cm1_a01x_any", name = "Civ Scream (Male 1)" }, { id = "cm2_a01x_any", name = "Civ Scream (Male 2)" },
		{ id = "cf1_a01x_any", name = "Civ Scream (Female 1)" }, { id = "cf2_a01x_any", name = "Civ Scream (Female 2)" },
		{ id = "th1_c01x_plu", name = "Gangsters Contact" }, { id = "th1_a01x_any", name = "[APA] Gangster: Stay back, bro!" }, { id = "sw2_m01x_plu", name = "SWAT: Retreat!" },
		{ id = "sw2_s01x_sin", name = "SWAT: Surrendering" }, { id = "sw1_g90", name = "SWAT: Fire! Fire!" },
	}},
	{ name = "SFX: UI & HUD", mode = "sfx", items = {
		{ id = "menu_enter", name = "Menu Enter" }, { id = "menu_exit", name = "Menu Exit" },
		{ id = "selection_next", name = "Selection Next" }, { id = "selection_previous", name = "Selection Previous" },
		{ id = "highlight", name = "Button Highlight" }, { id = "confirm_sound", name = "Confirm Sound" },
		{ id = "cancel_sound", name = "Cancel Sound" }, { id = "zoom_in", name = "Zoom In" },
		{ id = "zoom_out", name = "Zoom Out" }, { id = "box_tick", name = "Checkbox Tick" },
		{ id = "box_untick", name = "Checkbox Untick" }, { id = "slider_increase", name = "Slider Increase" },
		{ id = "slider_decrease", name = "Slider Decrease" }, { id = "slider_grab", name = "Slider Grab" },
		{ id = "slider_release", name = "Slider Release" }, { id = "count_1", name = "Cash Counter Tick" },
		{ id = "count_1_finished", name = "Cash Counter Done" }, { id = "cash_drop", name = "Cash Drop" },
		{ id = "money_throw", name = "Money Throw" }, { id = "item_buy", name = "Item Buy" },
		{ id = "item_sell", name = "Item Sell" }, { id = "perk_level_up", name = "Level Up!" },
		{ id = "award_earned", name = "Challenge / Award!" }, { id = "prompt_enter", name = "Prompt Enter" },
		{ id = "prompt_exit", name = "Prompt Exit" }, { id = "chat_message", name = "Chat Message Beep" },
		{ id = "last_10_seconds_warning", name = "Last 10s Warning" }, { id = "camera_monitor_change", name = "Camera Switch" },
		{ id = "jingle_bells", name = "Jingle Bells" },
	}},
	{ name = "SFX: GEAR & COMBAT", mode = "sfx", items = {
		{ id = "c4_beep", name = "C4 Beep" }, { id = "c4_plant", name = "C4 Plant" },
		{ id = "c4_explode", name = "C4 Explosion" }, { id = "trip_mine_attach", name = "Trip Mine Attach" },
		{ id = "trip_mine_beep_on", name = "Trip Mine Arm Beep" }, { id = "trip_mine_explode", name = "Trip Mine Explosion" },
		{ id = "ammo_bag_drop", name = "Ammo Bag Drop" }, { id = "ammo_bag_take", name = "Ammo Bag Take" },
		{ id = "doctor_bag_drop", name = "Medic Bag Drop" }, { id = "doctor_bag_take", name = "Medic Bag Heal" },
		{ id = "sentry_gun_fire", name = "Sentry Gun Fire" }, { id = "sentry_gun_destroy", name = "Sentry Destroyed" },
		{ id = "cable_tie_apply", name = "Cable Tie Apply" }, { id = "barricade_place", name = "Place Barricade" },
		{ id = "drill_start", name = "Drill Start" }, { id = "drill_loop", name = "Drill Loop" },
		{ id = "drill_jammed", name = "Drill Jammed!" }, { id = "drill_fix", name = "Drill Fixed" },
		{ id = "drill_done", name = "Drill Done" }, { id = "glass_break", name = "Glass Break" },
		{ id = "glass_shatter", name = "Glass Shatter" }, { id = "heart_beat", name = "Heart Beat (Low HP)" },
		{ id = "heart_beat_stop", name = "Heart Beat STOP" }, { id = "player_hit", name = "Player Hit" },
		{ id = "bullet_hit_armor", name = "Bullet Hit Armor" }, { id = "bullet_hit_flesh", name = "Bullet Hit Flesh" },
		{ id = "melee_hit", name = "Melee Hit" }, { id = "melee_swing", name = "Melee Swing" },
		{ id = "out_of_ammo_click", name = "Dry Fire Click" }, { id = "mask_on", name = "Mask On" },
		{ id = "mask_off", name = "Mask Off" }, { id = "m79_fire", name = "GL40 (M79) Fire" },
		{ id = "bull_fire", name = "Bronco .44 Shot" }, { id = "hk21_fire", name = "Brenner 21 Shot" },
		{ id = "remington_fire", name = "Reinbeck Shotgun" }, { id = "mossberg_fire", name = "Locomotive 12G" },
		{ id = "m4_fire", name = "AMCAR-4 Shot" }, { id = "ak47_fire", name = "AK Shot" },
		{ id = "m14_fire", name = "M308 Shot" }, { id = "mp5_fire", name = "Compact-5 Shot" },
		{ id = "mac11_fire", name = "Mark 11 Shot" }, { id = "c45_fire", name = "Crosskill .45 Shot" },
		{ id = "beretta_fire", name = "B9-S Shot" },
	}},
}

SoundboardGUI.VOICES = SoundboardGUI.VOICES or {
	{ char = nil, fallback = nil, label = "DEFAULT" },
	{ char = "wolf", aliases = { "german" }, fallback = "rb3", label = "WOLF" },
	{ char = "dallas", aliases = { "russian" }, fallback = "rb4", label = "DALLAS" },
	{ char = "chains", aliases = { "spanish" }, fallback = "rb1", label = "CHAINS" },
	{ char = "hoxton", aliases = { "american" }, fallback = "rb2", label = "HOXTON" },
}

SoundboardGUI.CATEGORIES = SoundboardGUI.CATEGORIES or {}
SoundboardGUI._visible = false
SoundboardGUI._cat_idx = 2
SoundboardGUI._voice_idx = 1
SoundboardGUI._mode = "say"
SoundboardGUI._search = ""
SoundboardGUI._scroll = 0
SoundboardGUI._cat_buttons = {}
SoundboardGUI._item_buttons = {}
SoundboardGUI._status = "Ready"
SoundboardGUI._last_sfx_id = nil
SoundboardGUI._live_map_events = {}
SoundboardGUI._last_say_t = 0

local WEAPON_LABELS = {
	beretta92 = "B9-S", c45 = "Crosskill", raging_bull = "Bronco",
	m4 = "AMCAR-4", ak47 = "AK", m14 = "M308",
	mp5 = "Compact-5", mac11 = "Mark 11", r870_shotgun = "Reinbeck",
	mossberg = "Locomotive", hk21 = "Brenner 21", m79 = "GL40",
	trip_mine = "TripMine", sentry_gun = "Sentry"
}

SoundboardGUI.HEIST_LABELS = {
	bank = "First World Bank (FWB)",
	heat_street = "Heat Street (STR)",
	apartment = "Panic Room (APA)",
	bridge = "Green Bridge (BRI)",
	diamond_heist = "Diamond Heist (DIA)",
	slaughter_house = "Slaughterhouse (SLH)",
	suburbia = "Counterfeit (CFT)",
	secret_stash = "Undercover (UND)",
	hospital = "No Mercy (HOS)"
}

SoundboardGUI.HEIST_PREFIXES = {
	fwb_ = "bank",
	str_ = "heat_street",
	apa_ = "apartment",
	bri_ = "bridge",
	dia_ = "diamond_heist",
	rph_ = "diamond_heist",
	slh_ = "slaughter_house",
	cft_ = "suburbia",
	und_ = "secret_stash",
	hos_ = "hospital"
}

function SoundboardGUI:_get_current_level_id()
	if Global and Global.level_data and type(Global.level_data.level_id) == "string" and Global.level_data.level_id ~= "" then
		return Global.level_data.level_id
	end
	if Global and Global.game_settings and type(Global.game_settings.level_id) == "string" and Global.game_settings.level_id ~= "" then
		return Global.game_settings.level_id
	end
	return nil
end

function SoundboardGUI:_detect_item_heist(item)
	if not item then return nil end
	if type(item.heist_id) == "string" and item.heist_id ~= "" then
		return item.heist_id
	end
	if type(item.map_hint) == "string" then
		local mh = string.lower(item.map_hint)
		if string.find(mh, "no mercy", 1, true) then return "hospital" end
		if string.find(mh, "diamond heist", 1, true) then return "diamond_heist" end
		if string.find(mh, "first world bank", 1, true) then return "bank" end
		if string.find(mh, "heat street", 1, true) then return "heat_street" end
		if string.find(mh, "panic room", 1, true) then return "apartment" end
		if string.find(mh, "green bridge", 1, true) then return "bridge" end
		if string.find(mh, "slaughterhouse", 1, true) then return "slaughter_house" end
		if string.find(mh, "counterfeit", 1, true) then return "suburbia" end
		if string.find(mh, "undercover", 1, true) then return "secret_stash" end
	end
	local low_id = string.lower(tostring(item.id or "") .. " " .. tostring(item.dialog_id or ""))
	for prefix, hid in pairs(self.HEIST_PREFIXES) do
		if string.sub(low_id, 1, #prefix) == prefix then
			return hid
		end
		if string.find(low_id, "_" .. prefix, 1, true) then
			return hid
		end
	end
	local low_name = string.lower(tostring(item.name or ""))
	if string.find(low_name, "[fwb]", 1, true) or string.find(low_name, "first world bank", 1, true) then return "bank" end
	if string.find(low_name, "[str]", 1, true) or string.find(low_name, "heat street", 1, true) then return "heat_street" end
	if string.find(low_name, "[apa]", 1, true) or string.find(low_name, "panic room", 1, true) then return "apartment" end
	if string.find(low_name, "[bri]", 1, true) or string.find(low_name, "green bridge", 1, true) then return "bridge" end
	if string.find(low_name, "[dia]", 1, true) or string.find(low_name, "diamond heist", 1, true) then return "diamond_heist" end
	if string.find(low_name, "[slh]", 1, true) or string.find(low_name, "slaughterhouse", 1, true) then return "slaughter_house" end
	if string.find(low_name, "[cft]", 1, true) or string.find(low_name, "counterfeit", 1, true) then return "suburbia" end
	if string.find(low_name, "[und]", 1, true) or string.find(low_name, "undercover", 1, true) then return "secret_stash" end
	if string.find(low_name, "[hos]", 1, true) or string.find(low_name, "no mercy", 1, true) then return "hospital" end
	return nil
end

function SoundboardGUI:_format_item_with_heist(item)
	local base_name = tostring(item.name or item.id or "")
	local hid = self:_detect_item_heist(item)
	if not hid then
		return base_name
	end
	local cur_lvl = self:_get_current_level_id()
	local short_tag = string.upper(string.sub(hid, 1, 3))
	if cur_lvl == hid then
		return "[CUR:" .. short_tag .. "] " .. base_name
	elseif cur_lvl then
		return "[OTHER:" .. short_tag .. "] " .. base_name
	else
		return "[" .. short_tag .. "] " .. base_name
	end
end


local function is_valid_event_name(s)
	if type(s) ~= "string" then return false end
	local len = #s
	if len < 3 or len > 64 then return false end
	if not string.match(s, "^[%w_]+$") then return false end
	local low = string.lower(s)
	if low == "none" or low == "nil" or low == "default" or low == "true" or low == "false" then return false end
	if low == "normal" or low == "hard" or low == "overkill" or low == "overkill_145" or low == "easy" then return false end
	if low == "primary" or low == "secondary" or low == "equipments" or low == "bullet" or low == "explosion" then return false end
	return true
end

-- Voice ids are character names ("dallas", ...) that map to speech prefixes
-- ("rb1".."rb4"). PAYDAY: The Heist stores the heisters under language-like
-- slot names. The game files prove the pairs: playermovement maps
-- russian -> "_dallas", american -> "_hoxton", spanish -> "_chains", and
-- german stays Wolf. CriminalsManager gives the voice per slot:
-- russian "rb4", american "rb2", german "rb3", spanish "rb1".
SoundboardGUI.CHAR_VOICE_FALLBACK = SoundboardGUI.CHAR_VOICE_FALLBACK or {
	dallas = "rb4", russian = "rb4",
	hoxton = "rb2", american = "rb2",
	wolf = "rb3", german = "rb3",
	chains = "rb1", spanish = "rb1"
}
SoundboardGUI.CHAR_VOICE_ALIAS = SoundboardGUI.CHAR_VOICE_ALIAS or {
	dallas = "russian", hoxton = "american", wolf = "german", chains = "spanish"
}

function SoundboardGUI:_voice_from_char_data(name)
	if type(name) ~= "string" or name == "" then return nil end
	local low = string.lower(name)
	-- The criminals manager holds the value the game sets at spawn, so it is the
	-- most reliable source. tweak_data comes second.
	if managers and managers.criminals and managers.criminals.character_static_data_by_name then
		local ok, sdata = pcall(function() return managers.criminals:character_static_data_by_name(low) end)
		if ok and type(sdata) == "table" then
			if type(sdata.voice) == "string" and sdata.voice ~= "" then return sdata.voice end
			if type(sdata.speech_prefix) == "string" and sdata.speech_prefix ~= "" then return sdata.speech_prefix end
		end
	end
	if tweak_data and tweak_data.character and tweak_data.character[low] then
		local cdata = tweak_data.character[low]
		if type(cdata.voice) == "string" and cdata.voice ~= "" then return cdata.voice end
		if type(cdata.speech_prefix) == "string" and cdata.speech_prefix ~= "" then return cdata.speech_prefix end
	end
	return nil
end

function SoundboardGUI:_resolve_char_voice(char_name)
	if type(char_name) ~= "string" or char_name == "" then return nil end
	local low = string.lower(char_name)
	local v = self:_voice_from_char_data(low)
	if v then return v end
	local alias = self.CHAR_VOICE_ALIAS and self.CHAR_VOICE_ALIAS[low]
	if alias then
		v = self:_voice_from_char_data(alias)
		if v then return v end
	end
	return self.CHAR_VOICE_FALLBACK[low]
end

-- Speech prefix for one VOICES entry. nil means DEFAULT (player's own voice).
function SoundboardGUI:_voice_for_entry(entry)
	if type(entry) ~= "table" then return nil end
	local v = self:_resolve_char_voice(entry.char)
	if v then return v end
	if type(entry.aliases) == "table" then
		for _, name in ipairs(entry.aliases) do
			v = self:_resolve_char_voice(name)
			if v then return v end
		end
	end
	if type(entry.fallback) == "string" and entry.fallback ~= "" then
		return entry.fallback
	end
	return nil
end

function SoundboardGUI:_voice_label()
	local entry = self.VOICES and self.VOICES[self._voice_idx or 1]
	return (entry and entry.label) or "DEFAULT"
end

function SoundboardGUI:_is_default_voice()
	return (self._voice_idx or 1) == 1
end

function SoundboardGUI:_get_default_player_voice()
	if managers and managers.criminals and managers.criminals.local_character_name then
		local ok, cname = pcall(function() return managers.criminals:local_character_name() end)
		if ok and cname then
			local v = self:_resolve_char_voice(cname)
			if v then return v end
		end
	end
	return nil
end

-- Set the 2D voice and the "robber" switch together, so dialog and units stay
-- in sync. The first call remembers the player's own voice.
function SoundboardGUI:_set_unit_voice(voice)
	if type(voice) ~= "string" or voice == "" then return end
	local player = managers and managers.player and managers.player:player_unit()
	if not alive(player) then return end
	local snd = player:sound()
	if snd then
		-- PDTH has no snd._voice field, so read the real voice from the character
		-- data. This keeps the restore on the right heister after an override.
		if not self._orig_voice then self._orig_voice = self:_get_default_player_voice() or snd._voice end
		pcall(function() if snd.set_voice then snd:set_voice(voice) end end)
		pcall(function() snd._voice = voice end)
		if snd._sound_source and snd._sound_source.set_switch then
			pcall(function() snd._sound_source:set_switch("robber", voice) end)
		end
	end
	if player.sound_source then
		local ss = player:sound_source()
		if ss and ss.set_switch then
			pcall(function() ss:set_switch("robber", voice) end)
		end
	end
end

-- Put the player's own voice back and forget the captured value, without
-- touching the speech state. A selected voice is a soundboard preview only, so
-- the player never keeps another heister's voice.
function SoundboardGUI:_put_back_own_voice()
	local own = self._orig_voice or self:_get_default_player_voice()
	if own then
		self:_set_unit_voice(own)
	end
	self._orig_voice = nil
end

-- Put the local player back on their own voice and clear the speaking flag.
function SoundboardGUI:restore_player_voice()
	local player = managers and managers.player and managers.player:player_unit()
	if not alive(player) then return end
	local snd = player:sound()
	if not snd then return end
	pcall(function() snd._speaking = nil end)
	self:_put_back_own_voice()
	self._voice_override_active = nil
end

function SoundboardGUI:_resolve_forced_voice_from_name(name)
	if type(name) ~= "string" then return nil end
	local low = string.lower(name)
	if string.find(low, "[hox]", 1, true) then
		return self:_resolve_char_voice("hoxton")
	elseif string.find(low, "[wolf]", 1, true) then
		return self:_resolve_char_voice("wolf")
	elseif string.find(low, "[chains]", 1, true) then
		return self:_resolve_char_voice("chains")
	elseif string.find(low, "[dallas]", 1, true) then
		return self:_resolve_char_voice("dallas")
	end
	return nil
end

function SoundboardGUI:get_selected_voice_id()
	local entry = self.VOICES and self.VOICES[self._voice_idx or 1]
	return self:_voice_for_entry(entry)
end

function SoundboardGUI:_rebuild_categories()
	local cats = {}
	local music_events = {}
	if tweak_data and tweak_data.music then
		pcall(function()
			local function collect_mus(tbl)
				for _, v in pairs(tbl) do
					if type(v) == "string" then
						music_events[string.lower(v)] = true
					elseif type(v) == "table" then
						collect_mus(v)
					end
				end
			end
			collect_mus(tweak_data.music)
		end)
	end

	local function is_music_item(ev, name)
		local low_ev = string.lower(tostring(ev or ""))
		local low_nm = string.lower(tostring(name or ""))
		if string.find(low_ev, "dancefloor", 1, true) or string.find(low_nm, "dancefloor", 1, true) then
			return false
		end
		if music_events[low_ev] then return true end
		if string.find(low_ev, "_music", 1, true) or string.find(low_ev, "anticipation", 1, true) or string.find(low_ev, "control", 1, true) then return true end
		return false
	end

	local custom_cat = { name = "CUSTOM / SPECIAL", mode = "sfx", items = {} }
	local custom_seen = {}
	local statics = type(self.STATIC_CATEGORIES) == "table" and self.STATIC_CATEGORIES or {}
	local first = statics[1]
	if type(first) == "table" and type(first.items) == "table" then
		for _, item in ipairs(first.items) do
			if type(item) == "table" and type(item.id) == "string" and not custom_seen[item.id] then
				custom_seen[item.id] = true
				table.insert(custom_cat.items, item)
			end
		end
	end
	table.insert(cats, custom_cat)

	for idx = 2, #statics do
		local cat = statics[idx]
		if type(cat) == "table" and type(cat.name) == "string" and type(cat.items) == "table" then
			table.insert(cats, cat)
		end
	end

	-- 1. ACTIVE HEIST DIALOGS (split into [ALL HEAR] character lines and [BAIN/MAP] global lines)
	local dlg_items, dlg_seen = {}, {}
	if managers and managers.dialog and managers.dialog._dialog_list then
		pcall(function()
			for did, ddata in pairs(managers.dialog._dialog_list) do
				if type(did) == "string" and type(ddata) == "table" then
					local snd = ddata.sound or did
					if is_valid_event_name(snd) and not dlg_seen[snd] then
						dlg_seen[snd] = true
						local is_char_line = not (string.sub(snd, 1, 5) == "Play_" or string.sub(snd, 1, 5) == "play_")
						table.insert(dlg_items, {
							id = snd,
							dialog_id = did,
							name = (is_char_line and "[ALL HEAR] " or "[BAIN/SFX] ") .. did,
							mode = is_char_line and "say" or "sfx"
						})
					end
				end
			end
		end)
		table.sort(dlg_items, function(a, b) return a.name < b.name end)
	end
	if #dlg_items > 0 then
		table.insert(cats, { name = "ACTIVE HEIST (" .. #dlg_items .. ")", mode = "say", items = dlg_items })
	end

	-- 2. MAP TRIGGERS & EMITTERS (live scan of current level's mission triggers & ambient sources)
	local map_items, map_seen = {}, {}
	self._live_map_events = {}
	if managers and managers.mission and managers.mission._scripts then
		pcall(function()
			for _, script in pairs(managers.mission._scripts) do
				if type(script) == "table" and type(script._elements) == "table" then
					for eid, el in pairs(script._elements) do
						local vals = type(el) == "table" and el._values
						local ev = type(vals) == "table" and vals.sound_event
						local edesc = (type(el) == "table" and type(el._editor_name) == "string" and el._editor_name ~= "") and el._editor_name or tostring(eid)
						if is_valid_event_name(ev) and not map_seen[ev] and not is_music_item(ev, edesc) then
							map_seen[ev] = true
							local entry = {
								id = ev,
								edesc = edesc,
								name = "[" .. edesc .. "] " .. ev,
								mode = "sfx",
								mission_el = el
							}
							table.insert(map_items, entry)
							table.insert(self._live_map_events, entry)
						elseif type(vals) == "table" then
							for vk, vv in pairs(vals) do
								if type(vk) == "string" and (string.find(string.lower(vk), "sound", 1, true) or string.find(string.lower(vk), "event", 1, true) or string.find(string.lower(vk), "audio", 1, true)) and is_valid_event_name(vv) and not map_seen[vv] and not is_music_item(vv, vk) then
									map_seen[vv] = true
									local edesc = (type(el._editor_name) == "string" and el._editor_name ~= "") and el._editor_name or tostring(eid)
									local entry = {
										id = vv,
										edesc = edesc,
										name = "[" .. edesc .. "] " .. vv,
										mode = "sfx",
										mission_el = el
									}
									table.insert(map_items, entry)
									table.insert(self._live_map_events, entry)
								end
							end
						end
					end
				end
			end
		end)
	end
	if managers and managers.sound_environment and managers.sound_environment.sources then
		pcall(function()
			local sources = managers.sound_environment:sources()
			if type(sources) == "table" then
				for _, src in ipairs(sources) do
					if src and src.sound_event then
						local ok_ev, ev = pcall(function() return src:sound_event() end)
						if ok_ev and is_valid_event_name(ev) and not map_seen[ev] then
							map_seen[ev] = true
							local entry = {
								id = ev,
								edesc = "Ambient",
								name = "[Ambient] " .. ev,
								mode = "sfx"
							}
							table.insert(map_items, entry)
							table.insert(self._live_map_events, entry)
						end
					end
				end
			end
		end)
	end
	if #map_items > 0 then
		table.sort(map_items, function(a, b) return a.name < b.name end)
		table.insert(cats, { name = "MAP SFX (" .. #map_items .. ")", mode = "sfx", items = map_items })

		local injected = {}
		for _, mitem in ipairs(map_items) do
			local low_all = string.lower(mitem.id .. " " .. (mitem.edesc or ""))
			if (string.find(low_all, "witch", 1, true) or string.find(low_all, "l4d", 1, true)) and not injected[mitem.id] and not custom_seen[mitem.id] then
				injected[mitem.id] = true
				custom_seen[mitem.id] = true
				table.insert(custom_cat.items, {
					id = mitem.id,
					name = "[Map Auto] " .. mitem.id,
					mode = "sfx",
					mission_el = mitem.mission_el
				})
			end
		end
	end

	-- 3. WEAPONS
	local wpn_items, wpn_seen = {}, {}
	if tweak_data and tweak_data.weapon then
		pcall(function()
			for wname, wdata in pairs(tweak_data.weapon) do
				if type(wname) == "string" and type(wdata) == "table" and type(wdata.sounds) == "table" then
					local label = WEAPON_LABELS[wname] or wname
					for skey, svalg in pairs(wdata.sounds) do
						if is_valid_event_name(svalg) and not wpn_seen[svalg] and not is_music_item(svalg, tostring(skey)) then
							wpn_seen[svalg] = true
							table.insert(wpn_items, {
								id = svalg,
								name = "[" .. label .. "] " .. tostring(skey) .. ": " .. svalg,
								mode = "sfx"
							})
						end
					end
				end
			end
		end)
		table.sort(wpn_items, function(a, b) return a.name < b.name end)
	end
	if #wpn_items > 0 then
		table.insert(cats, { name = "WEAPONS (" .. #wpn_items .. ")", mode = "sfx", items = wpn_items })
	end

	-- 4. INTERACTIONS & GEAR
	local int_items, int_seen = {}, {}
	if tweak_data and tweak_data.interaction then
		pcall(function()
			for iname, idata in pairs(tweak_data.interaction) do
				if type(iname) == "string" and type(idata) == "table" then
					for _, field in ipairs({ "sound_start", "sound_interupt", "sound_done", "sound_event" }) do
						local ev = idata[field]
						if is_valid_event_name(ev) and not int_seen[ev] and not is_music_item(ev, iname) then
							int_seen[ev] = true
							table.insert(int_items, {
								id = ev,
								name = "[" .. iname .. "] " .. ev,
								mode = "sfx"
							})
						end
					end
				end
			end
		end)
		table.sort(int_items, function(a, b) return a.name < b.name end)
	end
	if #int_items > 0 then
		table.insert(cats, { name = "INTERACT (" .. #int_items .. ")", mode = "sfx", items = int_items })
	end


	-- 6. ALL GAME SFX
	local all_items, all_seen, visited = {}, {}, {}
	for _, item in ipairs(map_items) do all_seen[item.id] = true; table.insert(all_items, item) end
	for _, item in ipairs(wpn_items) do if not all_seen[item.id] then all_seen[item.id] = true; table.insert(all_items, item) end end
	for _, item in ipairs(int_items) do if not all_seen[item.id] then all_seen[item.id] = true; table.insert(all_items, item) end end
	

	if tweak_data then
		pcall(function()
			local function scan_tweak(tbl, depth, in_sound_branch)
				if depth > 5 or visited[tbl] then return end
				visited[tbl] = true
				for k, v in pairs(tbl) do
					local kstr = type(k) == "string" and string.lower(k) or ""
					local is_snd_key = in_sound_branch
						or string.find(kstr, "sound", 1, true)
						or string.find(kstr, "stinger", 1, true)
						
						or string.find(kstr, "fire", 1, true)
						or string.find(kstr, "explode", 1, true)
						or string.find(kstr, "alert", 1, true)
						or string.find(kstr, "alarm", 1, true)
					if type(v) == "string" and is_snd_key and is_valid_event_name(v) and not all_seen[v] and not is_music_item(v, kstr) then
						all_seen[v] = true
						table.insert(all_items, { id = v, name = v, mode = "sfx" })
					elseif type(v) == "table" and kstr ~= "dialog" and kstr ~= "music" then
						scan_tweak(v, depth + 1, is_snd_key)
					end
				end
			end
			scan_tweak(tweak_data, 1, false)
		end)
		table.sort(all_items, function(a, b) return a.name < b.name end)
	end
	if #all_items > 0 then
		table.insert(cats, { name = "ALL GAME SFX (" .. #all_items .. ")", mode = "sfx", items = all_items })
	end


	-- 0. CURRENT HEIST (lines & SFX matching Global.level_data.level_id)
	local cur_level = self:_get_current_level_id()
	if cur_level then
		local cur_items, cur_seen = {}, {}
		for _, cat in ipairs(cats) do
			if type(cat.items) == "table" then
				for _, it in ipairs(cat.items) do
					local item_hid = self:_detect_item_heist(it)
					local key = tostring(it.id) .. "|" .. tostring(it.mode or cat.mode)
					local is_apa_extra = (cur_level == "apartment" and (string.sub(string.lower(tostring(it.id or "")), 1, 4) == "th1_" or string.find(string.lower(tostring(it.id or "") .. " " .. tostring(it.name or "")), "chavez", 1, true) ~= nil))
					local is_bri_extra = (cur_level == "bridge" and (tostring(it.map_hint or "") == "Green Bridge" or string.find(string.lower(tostring(it.id or "") .. " " .. tostring(it.name or "")), "bridge", 1, true) ~= nil or string.find(string.lower(tostring(it.id or "") .. " " .. tostring(it.name or "")), "giant", 1, true) ~= nil))
					if (item_hid == cur_level or is_apa_extra or is_bri_extra) and not cur_seen[key] then
						cur_seen[key] = true
						table.insert(cur_items, {
							id = it.id,
							ids = it.ids,
							auto_match = it.auto_match,
							map_hint = it.map_hint,
							heist_id = item_hid,
							name = it.name,
							mode = it.mode or cat.mode,
							mission_el = it.mission_el
						})
					end
				end
			end
		end
		if #cur_items > 0 then
			table.sort(cur_items, function(a, b) return tostring(a.name) < tostring(b.name) end)
			local hlabel = self.HEIST_LABELS[cur_level] or string.upper(cur_level)
			table.insert(cats, 1, { name = "MAP: " .. hlabel .. " (" .. #cur_items .. ")", mode = "say", items = cur_items })
		end
	end

	if type(self._cat_idx) ~= "number" or self._cat_idx < 1 or self._cat_idx > #cats then
		self._cat_idx = 1
	end
	self.CATEGORIES = cats
	self._rebuild_level = self:_get_current_level_id()
	self._last_rebuild_t = TimerManager and TimerManager:game() and TimerManager:game():time() or 0
end

function SoundboardGUI:_get_sound_source()
	if not self._sound_source and SoundDevice and SoundDevice.create_source then
		local ok, src = pcall(function() return SoundDevice:create_source("gui_soundboard") end)
		if ok and src then
			self._sound_source = src
		end
	end
	if self._sound_source then
		local pos = nil
		if managers and managers.viewport and managers.viewport.get_current_camera_position then
			local ok, cpos = pcall(function() return managers.viewport:get_current_camera_position() end)
			if ok and cpos then pos = cpos end
		end
		if not pos then
			local player = managers and managers.player and managers.player:player_unit()
			if alive(player) then pos = player:position() end
		end
		if pos then
			pcall(function() self._sound_source:set_position(pos) end)
		end
	end
	return self._sound_source
end

function SoundboardGUI:stop_sounds()
	local player = managers and managers.player and managers.player:player_unit()
	if alive(player) then
		if player:sound_source() then
			pcall(function() player:sound_source():stop() end)
		end
		if player:sound() then
			pcall(function()
				player:sound()._speaking = nil
				if player:sound().stop then
					player:sound():stop()
				end
			end)
		end
	end
	if self._sound_source then
		pcall(function() self._sound_source:stop() end)
	end
	if managers and managers.menu and managers.menu._sound_source then
		pcall(function() managers.menu._sound_source:stop() end)
	end
	-- Only the narrator voice of this mod is stopped. managers.dialog:stop()
	-- also kills mission and objective dialog, which desyncs the game.
	if managers and managers.dialog and managers.dialog._narrator_sound then
		pcall(function() managers.dialog._narrator_sound:stop() end)
	end
	if self._last_sfx_id then
		local last = self._last_sfx_id
		self:_try_post_id(last .. "_stop")
		self:_try_post_id("stop_" .. last)
		self._last_sfx_id = nil
	end
	self._last_say_t = 0
	self:restore_player_voice()
	self._status = "Stopped SFX & Voice Reset"
	if self._status_txt then local lvl_now = self:_get_current_level_id()
		if lvl_now then
			self._status_txt:set_text(self._status .. " | Map: " .. (self.HEIST_LABELS[lvl_now] or lvl_now))
		else
			self._status_txt:set_text(self._status)
		end end
end

function SoundboardGUI:play_selected()
	local item = self._selected_item or self._last_played_item
	if item then
		self:_play_item(item)
		return true
	end
	return false
end

-- Drop the workspace and forget its panel handles.
function SoundboardGUI:_destroy_workspace()
	if self._ws then
		local ws = self._ws
		self._ws = nil
		if Overlay and Overlay.gui then
			pcall(function() Overlay:gui():destroy_workspace(ws) end)
		end
	end
	self._root = nil
	self._win = nil
	self._mode_btn, self._mode_bg, self._mode_txt = nil, nil, nil
	self._voice_btn, self._voice_bg, self._voice_txt = nil, nil, nil
	self._stop_btn, self._stop_bg = nil, nil
	self._close_btn, self._close_bg = nil, nil
	self._search_box, self._search_txt = nil, nil
	self._status_txt = nil
	self._cat_buttons = {}
	self._item_buttons = {}
end

-- Give mouse, keyboard and the player controller back. Safe to call twice
-- and safe after a death or a level change (the old objects are gone then).
function SoundboardGUI:release_input()
	if self._ws and self._ws.disconnect_keyboard then
		pcall(function() self._ws:disconnect_keyboard() end)
	end
	if managers and managers.mouse_pointer and managers.mouse_pointer.remove_mouse then
		pcall(function() managers.mouse_pointer:remove_mouse("gsb_mouse_pointer") end)
	end
	if self._locked_controller then
		local ctrl = self._locked_controller
		self._locked_controller = nil
		local player = managers and managers.player and managers.player:player_unit()
		local current = alive(player) and player:base() and player:base():controller()
		local target = current or ctrl
		if target and target.set_enabled then
			pcall(function() target:set_enabled(true) end)
		end
	end
end

function SoundboardGUI:toggle()
	local now = TimerManager and TimerManager:game() and TimerManager:game():time() or 0
	if self._last_toggle_t and (now - self._last_toggle_t) < 0.12 then
		return
	end
	self._last_toggle_t = now
	if self._visible then
		self:hide()
	else
		local ok = pcall(function() self:show() end)
		if not ok then
			self._visible = false
			self:release_input()
			self:_destroy_workspace()
			local ok2 = pcall(function() self:_build_gui(); self:show() end)
			if not ok2 then
				self._visible = false
				self:release_input()
				self:_destroy_workspace()
				self._status = "GUI error"
			end
		end
	end
end

function SoundboardGUI:show()
	if self._visible then return end
	self._skip_next_text = true

	-- The full tweak_data scan is slow. Rebuild only when the level changed,
	-- the list is empty, or the cache is older than 10 s.
	local now = TimerManager and TimerManager:game() and TimerManager:game():time() or 0
	local level = self:_get_current_level_id()
	local prev_count = #(self.CATEGORIES or {})
	local stale = (prev_count == 0)
		or (level ~= self._rebuild_level)
		or (not self._last_rebuild_t)
		or ((now - self._last_rebuild_t) > 10)
	if stale then
		self:_rebuild_categories()
	end

	if not self._ws or stale or #self.CATEGORIES ~= prev_count then
		self:_destroy_workspace()
	end

	if not self._ws then
		local ok_build = pcall(function() self:_build_gui() end)
		if not ok_build or not self._ws then
			self:release_input()
			self:_destroy_workspace()
			self._visible = false
			return
		end
	end

	self._visible = true
	if self._ws.show then
		pcall(function() self._ws:show() end)
	end
	self:_refresh_list()

	if self._ws.connect_keyboard and Input and Input:keyboard() then
		pcall(function() self._ws:connect_keyboard(Input:keyboard()) end)
	end
	if self._root then
		pcall(function() self._root:enter_text(callback(self, self, "_on_enter_text")) end)
		pcall(function() self._root:key_press(callback(self, self, "_on_key_press")) end)
	end

	local player = managers and managers.player and managers.player:player_unit()
	if alive(player) and player:base() and player:base():controller() then
		if self._locked_controller then self:release_input() end
		self._locked_controller = player:base():controller()
		pcall(function() self._locked_controller:set_enabled(false) end)
	end

	if managers and managers.mouse_pointer then
		pcall(function()
			managers.mouse_pointer:use_mouse({
				mouse_move = callback(self, self, "_on_mouse_move"),
				mouse_press = callback(self, self, "_on_mouse_press"),
				id = "gsb_mouse_pointer"
			})
		end)
		if managers.mouse_pointer.set_pointer_image then
			pcall(function() managers.mouse_pointer:set_pointer_image("arrow") end)
		end
	end
end

function SoundboardGUI:hide()
	local was_visible = self._visible
	self._visible = false

	-- Keep the workspace so playback can continue, but never leave a preview
	-- voice on the player.
	if was_visible then
		self:_put_back_own_voice()
	end

	self:release_input()
	if self._ws then
		pcall(function() self._ws:hide() end)
	end
	self._skip_next_text = false
	self._scroll = 0
end

function SoundboardGUI:_build_gui()
	if #self.CATEGORIES == 0 then self:_rebuild_categories() end
	self._ws = Overlay:gui():create_screen_workspace()
	local root = self._ws:panel()
	self._root = root

	local sw, sh = root:w(), root:h()
	local win_w = math.min(1180, sw * 0.88)
	local win_h = math.min(730, sh * 0.85)
	local win_x = (sw - win_w) * 0.5
	local win_y = (sh - win_h) * 0.5

	local font = (tweak_data and tweak_data.menu and tweak_data.menu.small_font) or "fonts/font_univers_530_medium"
	local font_bold = (tweak_data and tweak_data.menu and tweak_data.menu.default_font) or "fonts/font_univers_530_bold"

	root:rect({ name = "dim_bg", x = 0, y = 0, w = sw, h = sh, color = Color(0.55, 0, 0, 0), layer = 1000 })

	local win = root:panel({ name = "main_win", x = win_x, y = win_y, w = win_w, h = win_h, layer = 1001 })
	self._win = win
	win:rect({ name = "win_bg", x = 0, y = 0, w = win_w, h = win_h, color = Color(0.94, 0.09, 0.10, 0.12), layer = 1 })

	local header_h = 44
	win:rect({ name = "header_bg", x = 0, y = 0, w = win_w, h = header_h, color = Color(1, 0.14, 0.15, 0.18), layer = 2 })
	win:text({
		name = "title", text = "GUI SOUNDBOARD", font = font_bold, font_size = 18,
		color = Color(1, 0.95, 0.30, 0.45), x = 16, y = 0, w = 185, h = header_h,
		align = "left", vertical = "center", layer = 3
	})

	self._mode_btn = win:panel({ x = 205, y = 7, w = 180, h = 30, layer = 3 })
	self._mode_bg = self._mode_btn:rect({ x = 0, y = 0, w = 180, h = 30, color = Color(1, 0.22, 0.24, 0.28), layer = 1 })
	self._mode_txt = self._mode_btn:text({
		text = "MODE: ALL HEAR (LOBBY)", font = font_bold, font_size = 13, color = Color.white,
		x = 0, y = 0, w = 180, h = 30, align = "center", vertical = "center", layer = 2
	})

	self._voice_btn = win:panel({ x = 395, y = 7, w = 165, h = 30, layer = 3 })
	self._voice_bg = self._voice_btn:rect({ x = 0, y = 0, w = 165, h = 30, color = Color(1, 0.22, 0.24, 0.28), layer = 1 })
	self._voice_txt = self._voice_btn:text({
		text = "VOICE: DEFAULT", font = font_bold, font_size = 13, color = Color(1, 0.45, 0.85, 1),
		x = 0, y = 0, w = 165, h = 30, align = "center", vertical = "center", layer = 2
	})

	self._stop_btn = win:panel({ x = 570, y = 7, w = 115, h = 30, layer = 3 })
	self._stop_bg = self._stop_btn:rect({ x = 0, y = 0, w = 115, h = 30, color = Color(1, 0.45, 0.22, 0.16), layer = 1 })
	self._stop_btn:text({
		text = "STOP / RESET", font = font_bold, font_size = 13, color = Color(1, 1, 0.82, 0.45),
		x = 0, y = 0, w = 115, h = 30, align = "center", vertical = "center", layer = 2
	})

	self._status_txt = win:text({
		name = "status", text = "LMB: Play | RMB: Stop & Reset", font = font, font_size = 13,
		color = Color(0.75, 0.78, 0.82, 0.88), x = 695, y = 0, w = math.max(80, win_w - 745), h = header_h,
		align = "left", vertical = "center", layer = 3
	})

	self._close_btn = win:panel({ x = win_w - 42, y = 7, w = 32, h = 30, layer = 3 })
	self._close_bg = self._close_btn:rect({ x = 0, y = 0, w = 32, h = 30, color = Color(1, 0.65, 0.15, 0.22), layer = 1 })
	self._close_btn:text({
		text = "X", font = font_bold, font_size = 16, color = Color.white,
		x = 0, y = 0, w = 32, h = 30, align = "center", vertical = "center", layer = 2
	})

	local side_w = 200
	local body_y = header_h + 6
	local body_h = win_h - body_y - 10

	local side_panel = win:panel({ x = 8, y = body_y, w = side_w, h = body_h, layer = 2 })
	side_panel:rect({ x = 0, y = 0, w = side_w, h = body_h, color = Color(0.9, 0.12, 0.13, 0.16), layer = 1 })

	self._search_box = side_panel:panel({ x = 6, y = 6, w = side_w - 12, h = 30, layer = 2 })
	self._search_box:rect({ x = 0, y = 0, w = side_w - 12, h = 30, color = Color(1, 0.06, 0.07, 0.09), layer = 1 })
	self._search_txt = self._search_box:text({
		text = "Search...", font = font, font_size = 13, color = Color(0.6, 0.8, 0.8, 0.8),
		x = 8, y = 0, w = side_w - 24, h = 30, align = "left", vertical = "center", layer = 2
	})

	self._cat_buttons = {}
	local cat_y = 44
	local avail_h = body_h - cat_y - 8
	local cat_h = math.min(30, math.floor(avail_h / math.max(1, #self.CATEGORIES)) - 3)
	for i, cat in ipairs(self.CATEGORIES) do
		local btn = side_panel:panel({ x = 6, y = cat_y + (i - 1) * (cat_h + 3), w = side_w - 12, h = cat_h, layer = 2 })
		local bg = btn:rect({ x = 0, y = 0, w = side_w - 12, h = cat_h, color = Color(1, 0.16, 0.17, 0.21), layer = 1 })
		local bar = btn:rect({ x = 0, y = 0, w = 3, h = cat_h, color = Color(0, 0.95, 0.25, 0.45), layer = 2 })
		local txt = btn:text({
			text = cat.name, font = font_bold, font_size = 12, color = Color.white,
			x = 10, y = 0, w = side_w - 24, h = cat_h, align = "left", vertical = "center", layer = 3
		})
		self._cat_buttons[i] = { panel = btn, bg = bg, bar = bar, txt = txt }
	end

	local grid_x = side_w + 16
	local grid_w = win_w - grid_x - 8
	local grid_panel = win:panel({ x = grid_x, y = body_y, w = grid_w, h = body_h, layer = 2 })
	grid_panel:rect({ x = 0, y = 0, w = grid_w, h = body_h, color = Color(0.85, 0.11, 0.12, 0.15), layer = 1 })

	self._cols, self._rows = 3, 21
	self._item_buttons = {}
	local col_gap, row_gap = 6, 3
	local item_w = (grid_w - 12 - col_gap * (self._cols - 1)) / self._cols
	local item_h = (body_h - 12 - row_gap * (self._rows - 1)) / self._rows

	local slot_idx = 0
	for c = 1, self._cols do
		for r = 1, self._rows do
			slot_idx = slot_idx + 1
			local ix = 6 + (c - 1) * (item_w + col_gap)
			local iy = 6 + (r - 1) * (item_h + row_gap)
			local btn = grid_panel:panel({ x = ix, y = iy, w = item_w, h = item_h, layer = 2 })
			local bg = btn:rect({ x = 0, y = 0, w = item_w, h = item_h, color = Color(0.85, 0.15, 0.16, 0.20), layer = 1 })
			local accent = btn:rect({ x = 0, y = 0, w = 3, h = item_h, color = Color(0.3, 0.5, 0.5, 0.55), layer = 2 })
			local txt = btn:text({
				text = "", font = font, font_size = 13, color = Color.white,
				x = 8, y = 0, w = item_w - 12, h = item_h, align = "left", vertical = "center", layer = 3
			})
			self._item_buttons[slot_idx] = { panel = btn, bg = bg, accent = accent, txt = txt, data = nil }
		end
	end
end

function SoundboardGUI:_get_filtered_items()
	local query = string.lower(self._search or "")
	local result = {}
	if query ~= "" then
		local seen = {}
		for _, cat in ipairs(self.CATEGORIES or {}) do
			if type(cat.items) == "table" then
				for _, item in ipairs(cat.items) do
					local key = (item.mode or cat.mode) .. ":" .. tostring(item.id)
					if not seen[key] and (string.find(string.lower(tostring(item.name or "")), query, 1, true) or string.find(string.lower(tostring(item.id)), query, 1, true)) then
						seen[key] = true
						table.insert(result, {
							id = item.id, ids = item.ids, auto_match = item.auto_match,
							map_hint = item.map_hint, name = item.name, mode = item.mode or cat.mode,
							mission_el = item.mission_el
						})
					end
				end
			end
		end
	else
		local cats = self.CATEGORIES or {}
		if type(self._cat_idx) ~= "number" or self._cat_idx < 1 or self._cat_idx > #cats then
			self._cat_idx = 1
		end
		local cat = cats[self._cat_idx]
		if cat and type(cat.items) == "table" then
			for _, item in ipairs(cat.items) do
				table.insert(result, {
					id = item.id, ids = item.ids, auto_match = item.auto_match,
					map_hint = item.map_hint, name = item.name, mode = item.mode or cat.mode,
					mission_el = item.mission_el
				})
			end
		end
	end
	return result
end

function SoundboardGUI:_refresh_list()
	if not (self._mode_txt and self._voice_txt and self._search_txt) then return end
	if type(self._voice_idx) ~= "number" or not (self.VOICES and self.VOICES[self._voice_idx]) then
		self._voice_idx = 1
	end
	for i, btn in ipairs(self._cat_buttons) do
		local selected = (i == self._cat_idx) and (self._search == "")
		btn.bg:set_color(selected and Color(1, 0.26, 0.16, 0.22) or Color(1, 0.16, 0.17, 0.21))
		btn.bar:set_color(selected and Color(1, 0.95, 0.25, 0.45) or Color(0, 0, 0, 0))
	end

	self._mode_txt:set_text(self._mode == "say" and "MODE: ALL HEAR (LOBBY)" or "MODE: LOCAL ONLY")
	self._mode_txt:set_color(self._mode == "say" and Color(1, 0.45, 1, 0.55) or Color(1, 1, 0.75, 0.35))
	self._voice_txt:set_text("VOICE: " .. self:_voice_label())

	if self._search == "" then
		self._search_txt:set_text("Search... (type here)")
		self._search_txt:set_color(Color(0.55, 0.75, 0.75, 0.8))
	else
		self._search_txt:set_text(self._search .. "|")
		self._search_txt:set_color(Color.white)
	end

	local items = self:_get_filtered_items()
	self._filtered_count = #items
	local max_slots = #self._item_buttons
	if self._scroll > math.max(0, #items - max_slots) then
		self._scroll = math.max(0, #items - max_slots)
	end

	for i = 1, max_slots do
		local slot = self._item_buttons[i]
		local item = items[i + self._scroll]
		if item then
			slot.panel:show()
			slot.txt:set_text(self:_format_item_with_heist(item))
			slot.data = item
			slot.bg:set_color(Color(0.85, 0.15, 0.16, 0.20))
			slot.accent:set_color(item.mode == "sfx" and Color(0.45, 0.35, 0.75, 1) or Color(0.35, 0.5, 0.5, 0.55))
		else
			slot.panel:hide()
			slot.data = nil
		end
	end
end

function SoundboardGUI:_try_post_id(id)
	local player = managers and managers.player and managers.player:player_unit()
	if alive(player) and player:sound_source() then
		local ok, res = pcall(function() return player:sound_source():post_event(id) end)
		if ok and res then self._last_sfx_id = id; return true end
	end
	local src = self:_get_sound_source()
	if src then
		local ok, res = pcall(function() return src:post_event(id) end)
		if ok and res then self._last_sfx_id = id; return true end
	end
	if managers and managers.menu and managers.menu._sound_source then
		local ok, res = pcall(function() return managers.menu._sound_source:post_event(id) end)
		if ok and res then self._last_sfx_id = id; return true end
	end
	if managers and managers.menu and managers.menu.post_event then
		local ok, res = pcall(function() return managers.menu:post_event(id) end)
		if ok and res then self._last_sfx_id = id; return true end
	end
	return false
end

-- Other clients hear one Wwise event through the game's own
-- "sync_player_sound" RPC. The receiver posts the same event on our unit, so a
-- peer hears it even without this mod. The receiver only accepts it in game.
function SoundboardGUI:_broadcast_play(event_id)
	if type(event_id) ~= "string" or event_id == "" then return false end
	local player = managers and managers.player and managers.player:player_unit()
	if not alive(player) or type(player.network) ~= "function" then return false end
	local ok = pcall(function() player:network():send("sync_player_sound", event_id, "nil") end)
	return ok
end

function SoundboardGUI:_play_direct_sfx(id, sync)
	local played_ev = nil
	if self:_try_post_id(id) then
		played_ev = id
	elseif string.sub(id, 1, 5) == "Play_" and self:_try_post_id("play_" .. string.sub(id, 6)) then
		played_ev = "play_" .. string.sub(id, 6)
	elseif string.sub(id, 1, 5) == "play_" and self:_try_post_id("Play_" .. string.sub(id, 6)) then
		played_ev = "Play_" .. string.sub(id, 6)
	elseif self:_try_post_id("Play_" .. id) then
		played_ev = "Play_" .. id
	elseif self:_try_post_id("play_" .. id) then
		played_ev = "play_" .. id
	end

	if not played_ev and managers and managers.dialog then
		if managers.dialog._dialog_list then
			if managers.dialog._dialog_list[id] then
				local snd = managers.dialog._dialog_list[id].sound
				if snd and self:_try_post_id(snd) then played_ev = snd end
			end
			if not played_ev then
				local low_id = string.lower(id)
				for did, ddata in pairs(managers.dialog._dialog_list) do
					if type(did) == "string" and type(ddata) == "table" and string.lower(did) == low_id then
						local snd = ddata.sound or did
						if self:_try_post_id(snd) then
							played_ev = snd
							break
						end
					end
				end
			end
		end
		if not played_ev and managers.dialog.queue_dialog then
			local ok, res = pcall(function() return managers.dialog:queue_dialog(id, {}) end)
			if ok and res then played_ev = id end
		end
	end

	-- The event is local only. Send it to the other clients through the game's own
	-- sound RPC so they hear it too.
	if played_ev and sync then
		self:_broadcast_play(played_ev)
	end
	return played_ev ~= nil, played_ev
end

function SoundboardGUI:_play_item(item)
	if not item then return end
	self._selected_item = item
	self._last_played_item = item
	local is_lobby_sync = (self._mode == "say")
	local item_type = item.mode or "say"
	local player = managers and managers.player and managers.player:player_unit()

	if item_type == "say" and alive(player) and player:sound() then
		-- An explicit voice selection wins. A "[Hox]" / "[Wolf]" name tag picks
		-- the voice only while DEFAULT is selected, and the voice is set back
		-- after the call, so no stale voice stays on the player.
		local forced = nil
		if self:_is_default_voice() then
			forced = self:_resolve_forced_voice_from_name(item.name)
		end
		self:_set_unit_voice(forced or self:get_selected_voice_id())
		pcall(function() player:sound()._speaking = nil end)
		self._voice_override_active = true
		local ok_say, say_res = pcall(function() return player:sound():say(item.id, is_lobby_sync) end)
		self._voice_override_active = nil
		-- say() can sync only the names from the game's own speech list. Send the
		-- other lines with the sound RPC so the other players still hear them.
		if ok_say and say_res and is_lobby_sync then
			local map = PlayerSound and PlayerSound._event_id_transl_map
			if type(map) ~= "table" or not map[item.id] then
				self:_broadcast_play(item.id)
			end
		end
		self:_put_back_own_voice()
		if not (ok_say and say_res) then
			local ok_sfx, actual_ev = self:_play_direct_sfx(item.id, is_lobby_sync)
			if ok_sfx then
				self._status = (is_lobby_sync and "ALL HEAR (SFX/DLG): " or "LOCAL SFX/DLG: ") .. (actual_ev or item.id)
				if self._status_txt then self._status_txt:set_text(self._status) end
				return
			elseif managers and managers.dialog and managers.dialog.queue_dialog then
				local ok_q, q_res = pcall(function() return managers.dialog:queue_dialog(item.id, {}) end)
				if ok_q and q_res then
					self._status = (is_lobby_sync and "ALL HEAR (DLG): " or "LOCAL DLG: ") .. item.id
					if self._status_txt then self._status_txt:set_text(self._status) end
					return
				end
			end
		end
		local now = TimerManager and TimerManager:game() and TimerManager:game():time() or 0
		local fast = (now - self._last_say_t) < 0.85
		self._last_say_t = now
		if is_lobby_sync then
			self._status = (fast and "ALL HEAR (slow down!): " or "ALL HEAR (VOICE): ") .. item.id
		else
			self._status = "LOCAL VOICE: " .. item.id
		end
	elseif item.mission_el then
		local ok2, actual_ev = self:_play_direct_sfx(item.id, is_lobby_sync)
		if not ok2 and is_lobby_sync and Network and Network.is_server and Network:is_server() and alive(player) then
			local ok_el = pcall(function()
				local prev_en = item.mission_el._values and item.mission_el._values.enabled
				if item.mission_el._values then item.mission_el._values.enabled = true end
				item.mission_el:on_executed(player)
				if item.mission_el._values then item.mission_el._values.enabled = prev_en end
			end)
			if ok_el then
				actual_ev = item.id
				ok2 = true
				self:_broadcast_play(item.id)
			end
		end
		self._status = (ok2 and ((is_lobby_sync and "ALL HEAR (MAP): " or "LOCAL MAP: ") .. (actual_ev or item.id))) or ("Unloaded: " .. item.id)
	elseif item.ids or item.auto_match then
		local candidates, seen = {}, {}
		if item.auto_match and self._live_map_events then
			for _, me in ipairs(self._live_map_events) do
				local hay = string.lower(me.id .. " " .. (me.edesc or ""))
				for _, kw in ipairs(item.auto_match) do
					if string.find(hay, string.lower(kw), 1, true) and not seen[me.id] then
						seen[me.id] = true
						table.insert(candidates, me)
					end
				end
			end
		end
		if #candidates == 0 and self.CATEGORIES then
			for _, cat in ipairs(self.CATEGORIES) do
				if string.find(string.upper(tostring(cat.name or "")), "MAP SFX", 1, true) and type(cat.items) == "table" then
					for _, mitem in ipairs(cat.items) do
						local hay = string.lower(tostring(mitem.id or "") .. " " .. tostring(mitem.name or ""))
						for _, kw in ipairs(item.auto_match or {}) do
							if string.find(hay, string.lower(kw), 1, true) and not seen[mitem.id] then
								seen[mitem.id] = true
								table.insert(candidates, mitem)
								break
							end
						end
					end
				end
			end
		end
		if item.ids then
			for _, cid in ipairs(item.ids) do
				if not seen[cid] then
					seen[cid] = true
					table.insert(candidates, { id = cid })
				end
			end
		end

		local played_id = nil
		local host_synced = false
		for _, cand in ipairs(candidates) do
			if cand.mission_el and is_lobby_sync and Network and Network.is_server and Network:is_server() and alive(player) then
				local ok_m = pcall(function() cand.mission_el:on_executed(player) end)
				if ok_m then
					played_id = cand.id
					host_synced = true
					break
				end
			end
			local ok, actual_ev = self:_play_direct_sfx(cand.id, is_lobby_sync)
			if ok then
				played_id = actual_ev or cand.id
				break
			end
		end
		if played_id then
			if host_synced then
				-- A mission element runs on one client only, so send the event out.
				self:_broadcast_play(played_id)
				self._status = "ALL HEAR (HOST MAP): " .. played_id
			else
				self._status = (is_lobby_sync and "ALL HEAR (SFX): " or "LOCAL SFX: ") .. played_id
			end
		else
			local hint = item.map_hint and (" (Needs " .. item.map_hint .. " or check MAP SFX)") or ""
			self._status = "Not matched" .. hint .. ": " .. item.id
		end
	else
		local ok, actual_ev = self:_play_direct_sfx(item.id, is_lobby_sync)
		if ok then
			self._status = (is_lobby_sync and "ALL HEAR (SFX): " or "LOCAL SFX: ") .. (actual_ev or item.id)
		else
			self._status = "Unloaded (other heist/bank): " .. item.id
		end
	end

	if self._status_txt then
		self._status_txt:set_text(self._status)
	end
end

function SoundboardGUI:_on_mouse_move(o, x, y)
	if not self._visible then return end
	for _, slot in ipairs(self._item_buttons) do
		if slot.data and slot.panel:inside(x, y) then
			slot.bg:set_color(Color(1, 0.28, 0.18, 0.24))
			slot.accent:set_color(Color(1, 0.95, 0.25, 0.45))
		elseif slot.data then
			slot.bg:set_color(Color(0.85, 0.15, 0.16, 0.20))
			slot.accent:set_color(slot.data.mode == "sfx" and Color(0.45, 0.35, 0.75, 1) or Color(0.35, 0.5, 0.5, 0.55))
		end
	end
end

function SoundboardGUI:_on_mouse_press(o, button, x, y)
	if not self._visible then return end
	if not (self._root and self._close_btn and self._stop_btn and self._search_box and self._mode_btn and self._voice_btn) then return end

	if button == Idstring("mouse wheel down") then
		if self._filtered_count and self._filtered_count > #self._item_buttons then
			self._scroll = math.min(self._filtered_count - #self._item_buttons, self._scroll + 3)
			self:_refresh_list()
		end
		return
	elseif button == Idstring("mouse wheel up") then
		if self._scroll > 0 then
			self._scroll = math.max(0, self._scroll - 3)
			self:_refresh_list()
		end
		return
	elseif button == Idstring("1") then
		self:stop_sounds()
		return
	end

	if button ~= Idstring("0") then return end

	if self._close_btn:inside(x, y) then self:hide() return end
	if self._stop_btn:inside(x, y) then self:stop_sounds() return end
	if self._search_box:inside(x, y) then self._search = ""; self._scroll = 0; self:_refresh_list() return end
	if self._mode_btn:inside(x, y) then self._mode = (self._mode == "say") and "sfx" or "say"; self:_refresh_list() return end
	if self._voice_btn:inside(x, y) then
		self._voice_idx = (self._voice_idx % #self.VOICES) + 1
		self:_refresh_list()
		return
	end

	for i, btn in ipairs(self._cat_buttons) do
		if btn.panel:inside(x, y) then
			self._cat_idx = i
			self._search = ""
			self._scroll = 0
			self:_refresh_list()
			return
		end
	end

	for _, slot in ipairs(self._item_buttons) do
		if slot.data and slot.panel:inside(x, y) then
			self:_play_item(slot.data)
			return
		end
	end
end

function SoundboardGUI:_on_enter_text(o, s)
	if not self._visible then return end
	if self._skip_next_text then
		self._skip_next_text = false
		return
	end
	if s and s ~= "" and string.byte(s, 1) >= 32 then
		self._search = self._search .. s
		self._scroll = 0
		self:_refresh_list()
	end
end

function SoundboardGUI:_on_key_press(o, k)
	if not self._visible then return end
	if k == Idstring("backspace") then
		if #self._search > 0 then
			self._search = string.sub(self._search, 1, -2)
			self._scroll = 0
			self:_refresh_list()
		end
	elseif k == Idstring("esc") or k == Idstring("escape") then
		self:hide()
	end
end

-- Voice hook. The old version forced the selected voice on every say() call in
-- the game, including AI units, and never put it back. Now only the local
-- player's sound is touched, and only while the soundboard posts its own line.
if PlayerSound and not SoundboardGUI._voice_hook_installed then
	SoundboardGUI._voice_hook_installed = true
	local _orig_playersound_say = PlayerSound.say
	if type(_orig_playersound_say) == "function" then
		function PlayerSound:say(sound_name, sync, skip_prefix, ...)
			local gui = SoundboardGUI
			if gui and gui._voice_override_active then
				local unit = self._unit
				local player = managers and managers.player and managers.player:player_unit()
				if unit and alive(player) and unit == player then
					local forced = gui.get_selected_voice_id and gui:get_selected_voice_id()
					if forced then
						pcall(function() gui:_set_unit_voice(forced) end)
					end
				end
			end
			return _orig_playersound_say(self, sound_name, sync, skip_prefix, ...)
		end
	end
end
