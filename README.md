<img width="3456" height="1152" alt="Gemini_Generated_Image_dyiebxdyiebxdyie" src="https://github.com/user-attachments/assets/bd369ef3-e0ab-4e9d-837c-ebd3213e4fee" />

# GUI Soundboard — PAYDAY: The Heist

An in-game visual soundboard mod for **PAYDAY: The Heist** built for **DAHM4PD / DorHUD**. It provides an interactive UI with real-time search, categorized voice lines, heist quotes, map triggers, SFX, and a live character voice switcher.

**Author:** [DDOSBOX](https://github.com/DDOSBOX)

---

## Features

* **Interactive GUI Window:** Clean overlay menu with mouse pointer support, scroll wheel navigation, and instant live search across all categories.
* **Lobby & Local Playback Modes:**
  * `MODE: ALL HEAR (LOBBY)` — broadcasts supported heister voice lines, heist quotes, and synced unit sound events to other players in the lobby.
  * `MODE: LOCAL ONLY` — plays any voice line, Bain quote, music track, or sound effect locally without broadcasting.
* **Live Voice Switcher:** Switch your character's voice profile on the fly between **Default**, **Wolf** (`rb1`), **Dallas** (`rb2`), **Chains** (`rb4`), and **Hoxton** (`rb3`), with automatic voice restoration on close or reset.
* **Dynamic Heist & Map Scanners:** Automatically scans the active heist for mission sound triggers, ambient emitters, weapon sounds, interaction cues, and music tracks.
* **Quick Controls:**
  * **Left Mouse Button (LMB):** Play selected sound/quote.
  * **Right Mouse Button (RMB) / `STOP / RESET`:** Stop active sounds and restore your default character voice.
  * **Escape:** Close the soundboard window.
<img width="1920" height="1080" alt="20261210071924_1" src="https://github.com/user-attachments/assets/7e8ec902-377f-4707-bdcf-31a1d057d573" />

---

## Requirements

* **PAYDAY: The Heist** (Steam)
* **DAHM4PD / DorHUD** mod framework installed

---

## Installation

1. Download or clone this repository into your game's `mods` folder so the path looks like:
   ```text
   PAYDAY The Heist/mods/gui_soundboard/
   ```
2. Make sure the folder contains:
   * `base.lua`
   * `modhooks.lua`
   * `modoptions.lua`
   * `soundboard_gui.lua`
   * `sounds.lua`
3. Launch **PAYDAY: The Heist**, open **Options → Mod Options → GUI Soundboard**, and bind a hotkey to **Open / Close Soundboard GUI**.

---

## Technical Notes

* **Voice Synchronization:** Uses native `PlayerSound` numeric `event_id` mapping via the `say` RPC so vanilla peers hear synced heister lines without needing the mod installed.
* **Unit Sound Sync:** Uses native `sync_player_sound` RPC for unit-level sound events supported by the loaded Wwise soundbanks.
* **Host Map Triggers:** When playing as the host, level-specific mission sound elements can be executed directly via mission script elements.

---

## License & Credits

Created by **DDOSBOX**. Feel free to open issues or submit suggestions in the repository.

<img width="1024" height="1024" alt="image_434f0369-ff91-4de2-af5f-cef075d0383a" src="https://github.com/user-attachments/assets/83a625f5-c05d-4eb4-912a-5c2a281bed8a" />
