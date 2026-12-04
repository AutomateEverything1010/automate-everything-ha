<div align="center">

<img src="images/banner.svg" alt="Visual Dashboard: real device pictures that light up" width="100%">

<br>

![Home Assistant](https://img.shields.io/badge/Home%20Assistant-dashboard-18BCF2?style=for-the-badge&logo=homeassistant&logoColor=white)
![HACS](https://img.shields.io/badge/HACS-required-41BDF5?style=for-the-badge&logo=homeassistantcommunitystore&logoColor=white)
![Layout](https://img.shields.io/badge/layout-sections-343434?style=for-the-badge)
![License](https://img.shields.io/badge/license-MIT-3DDC84?style=for-the-badge)

**▶️ Watch the video:** *link coming soon*

### 📋 Get the YAML

[![Copy the YAML](https://img.shields.io/badge/📋_Copy_the_YAML-below_↓-00BCD4?style=for-the-badge)](#-the-complete-yaml)
[![Open the YAML file](https://img.shields.io/badge/📄_Open_the_file-visual--dashboard.yaml-F2B35B?style=for-the-badge)](visual-dashboard.yaml)
[![Raw YAML](https://img.shields.io/badge/⬇️_Raw_/_download-plain_text-343434?style=for-the-badge)](https://raw.githubusercontent.com/AutomateEverything1010/automate-everything-ha/main/visual-dashboard/visual-dashboard.yaml)

[What it does](#-what-it-does) ·
[The YAML](#-the-complete-yaml) ·
[What you need](#-what-you-need) ·
[Setup in 5 steps](#-setup-in-5-steps) ·
[Entity map](#%EF%B8%8F-entity-map-what-to-replace) ·
[Troubleshooting](#-troubleshooting)

</div>

---

## ✨ What it does

Instead of a wall of icons, every device on this dashboard is **a picture of the device itself**, and the picture **changes when the device turns on**. Anyone in the house can tell at a glance what's on and tap it.

<div align="center">
<img src="images/preview.jpg" alt="Preview of the visual dashboard on a wall tablet" width="100%">
</div>

<br>

| Off | On | Device | What you can do |
|:-:|:-:|---|---|
| <img src="assets/Chandelier_off.png" width="110"> | <img src="assets/Chandelier_on.png" width="110"> | 💎 **Chandelier** | Tap to toggle, plus a pop-up with colour, dim and brighter |
| <img src="assets/ceiling-light-off.png" width="110"> | <img src="assets/ceiling-light-on.png" width="110"> | 💡 **Ceiling light** | Tap to toggle |
| <img src="assets/wall-light-off.png" width="110"> | <img src="assets/wall-light-on.png" width="110"> | 🕯️ **Wall light** | Tap to toggle |
| <img src="assets/COP-light-off.png" width="110"> | <img src="assets/COP-light-on.png" width="110"> | 📏 **Profile (COP) light** | Tap to toggle |
| <img src="assets/AC-off.png" width="110"> | <img src="assets/AC-on.png" width="110"> | ❄️ **Air conditioner** | Tap to toggle, with a temperature pop-up |
| <img src="assets/speaker-off.png" width="110"> | <img src="assets/speaker-on.png" width="110"> | 🔊 **Speaker** | Power on and off, with full Sonos controls |
| <img src="assets/nuuk_fan_off.png" width="110"> | <img src="assets/nuuk_fan_on_airflow.png" width="110"> | 🌀 **Fan + lamp** | Power, lamp, mode, speed and swing buttons |
| <img src="assets/Aquarium-off.jpeg" width="110"> | <img src="assets/Aquarium-all-on.jpeg" width="110"> | 🐠 **Aquarium** | LED strip, lights, filter, 4 dimmable lights and water temperature |

Also included: a **big clock**, **temperature and humidity chips**, and **Guest Mode / Away Mode** buttons.

---

## 🛒 What you need

Install these through **[HACS](https://hacs.xyz)** first. The dashboard won't load without them.

| | Add-on | Type | Used for |
|:-:|---|---|---|
| 🧱 | [**button-card**](https://github.com/custom-cards/button-card) | Card | Every picture tile |
| 🍄 | [**Mushroom**](https://github.com/piitaya/lovelace-mushroom) | Card | Chips and the aquarium light sliders |
| 🫧 | [**Bubble Card**](https://github.com/Clooos/Bubble-Card) | Card | The chandelier pop-up |
| 🔊 | [**Sonos Card**](https://github.com/punxaphil/custom-sonos-card) | Card | Speaker controls (skip it if you don't have Sonos) |
| 🎨 | [**card-mod**](https://github.com/thomasloven/lovelace-card-mod) | Plugin | Styling |
| 🪟 | [**browser_mod**](https://github.com/thomasloven/hass-browser_mod) | Integration | The AC temperature pop-up |
| 📺 | [**kiosk-mode**](https://github.com/NemesisRE/kiosk-mode) | Plugin | Optional, hides the header on a wall tablet |
| 🌫️ | **Frosted Glass Dark Lite** theme | Theme | The frosted-glass look (search for it in HACS → Themes) |

---

## 🚀 Setup in 5 steps

### 1️⃣ Install the add-ons

Install everything in the table above through HACS, then **restart Home Assistant** and **refresh your browser** (Ctrl/Cmd + Shift + R).

### 2️⃣ Copy the pictures into Home Assistant

Copy this folder's [`assets/`](assets) folder to **`/config/www/assets/`** on your Home Assistant.

> 💡 The easiest ways are the **Samba share** add-on (open the `config` share from Finder or Explorer) or the **File editor** / **Studio Code Server** add-on.
> Files in `/config/www/` are served as `/local/`, so the YAML finds them at `/local/assets/...`. Keep the folder name **`assets`**.
> If `www` didn't exist before, **restart Home Assistant** once.

### 3️⃣ Create the dashboard and paste the YAML

1. **Settings → Dashboards → ➕ Add dashboard → New dashboard from scratch**
2. Open it → **✏️ Edit** → **⋮ → Raw configuration editor**
3. **Delete everything** and paste in **[the complete YAML](#-the-complete-yaml)** (use the copy button), then **Save**

### 4️⃣ Point it at your devices

Every entity in the YAML starts with **`your_`**, like `switch.your_wall_light`. Use the **[entity map](#%EF%B8%8F-entity-map-what-to-replace)** below and replace each one with your own entity ID.

> 🔍 **Find your entity IDs:** Settings → Devices & services → **Entities** → search → click it → ⚙️ → copy the **Entity ID**.
> ✂️ **Don't have a device?** Delete its card from the YAML, or leave it: it just shows "entity not available".

### 5️⃣ Kiosk mode (optional)

Replace **`YOUR_HA_USERNAME`** at the top with the Home Assistant user your wall tablet logs in as. If you don't use kiosk-mode, delete the whole `kiosk_mode:` block.

---

## 🗺️ Entity map: what to replace

Use **find & replace** in the raw editor. The left column is what's in the YAML now, and the right column is what to change it to.

<details open>
<summary><b>💡 Lights & switches</b></summary>

<br>

| | Placeholder in the YAML | Replace with your... |
|:-:|---|---|
| <img src="assets/ceiling-light-on.png" width="48"> | `switch.your_ceiling_light` | Ceiling light switch |
| <img src="assets/wall-light-on.png" width="48"> | `switch.your_wall_light` | Wall light switch |
| <img src="assets/COP-light-on.png" width="48"> | `switch.your_cop_light` | Profile / cove light switch |
| 🪜 | `switch.your_below_staircase_light` | Any extra light (the "Below staircase" button) |

</details>

<details open>
<summary><b>💎 Chandelier</b> (IR/RF remote buttons, e.g. Broadlink)</summary>

<br>

| | Placeholder in the YAML | Replace with your... |
|:-:|---|---|
| <img src="assets/Chandelier_on.png" width="48"> | `input_boolean.your_chandelier_on` | Helper that remembers if it's on (the picture follows this) |
| 🔘 | `button.your_chandelier_power` | Power button |
| 🎨 | `button.your_chandelier_colour` | Colour / warm-light button |
| 🔅 | `button.your_chandelier_dimmer` | Dim button |
| 🔆 | `button.your_chandelier_brighter` | Brighter button |

</details>

<details open>
<summary><b>❄️ Air conditioner</b></summary>

<br>

| | Placeholder in the YAML | Replace with your... |
|:-:|---|---|
| <img src="assets/AC-on.png" width="48"> | `climate.your_ac` | AC climate entity |
| 📜 | `script.your_ac_toggle` | Script that turns the AC on or off |

</details>

<details open>
<summary><b>🔊 Speaker</b></summary>

<br>

| | Placeholder in the YAML | Replace with your... |
|:-:|---|---|
| <img src="assets/speaker-on.png" width="48"> | `switch.your_speaker_power` | Smart plug / power switch of the speaker |
| 🎵 | `media_player.your_speaker` | Sonos (or other) media player |
| 🔘 | `input_boolean.your_speaker_control` | Helper that shows or hides the speaker controls |
| ⚠️ | `input_boolean.your_speaker_alert` | Helper behind the "SPEAKER POWER IS OFF" warning |

</details>

<details open>
<summary><b>🌀 Fan + lamp</b> (IR remote buttons)</summary>

<br>

| | Placeholder in the YAML | Replace with your... |
|:-:|---|---|
| <img src="assets/nuuk_fan_on_airflow.png" width="48"> | `input_boolean.your_fan_on` | Helper that remembers if the fan is on |
| <img src="assets/nuuk_lamp_on.png" width="48"> | `input_boolean.your_lamp_on` | Helper that remembers if the lamp is on |
| 📜 | `script.your_fan_power_toggle` / `script.your_lamp_toggle` | Scripts that toggle the fan and the lamp |
| 🔘 | `button.your_fan_power` · `_mode` · `_speed` · `_swing` | The remote's buttons |

</details>

<details open>
<summary><b>🐠 Aquarium</b></summary>

<br>

| | Placeholder in the YAML | Replace with your... |
|:-:|---|---|
| <img src="assets/Aquarium-strip-on.jpeg" width="48"> | `switch.your_aquarium_led_strip` | LED strip switch |
| <img src="assets/Aquarium-lights-on.jpeg" width="48"> | `switch.your_aquarium_lights` | Main lights switch |
| 🫧 | `switch.your_aquarium_filter` / `switch.your_aquarium_filter_2` | Filter / pump switches |
| 💡 | `light.your_aquarium_light_1` … `_4` | The 4 dimmable aquarium lights |
| 🌡️ | `sensor.your_aquarium_water_temperature` | Water temperature sensor |

</details>

<details open>
<summary><b>🏠 Room & modes</b></summary>

<br>

| | Placeholder in the YAML | Replace with your... |
|:-:|---|---|
| 🌡️ | `sensor.your_room_temperature` | Room temperature sensor |
| 💧 | `sensor.your_room_humidity` | Room humidity sensor |
| 👥 | `input_boolean.your_guest_mode` | Guest Mode helper |
| 🏃 | `input_boolean.your_away_mode` | Away Mode helper |

</details>

> 💡 **The `input_boolean` helpers** are Toggle helpers: Settings → Devices & services → Helpers → ➕ Create helper → **Toggle**.
> **The `script` entries** are your own scripts. Your setup might not need them, so point those buttons at a normal `switch` or `light` instead.

---

## 📋 The complete YAML

This is the whole dashboard, ready to paste into the **raw configuration editor**. Hover over it and click the **copy button** in the top-right corner.

> ✏️ Then replace every `your_...` entity using the **[entity map](#%EF%B8%8F-entity-map-what-to-replace)** above.

<!-- YAML:START (auto-generated from visual-dashboard.yaml by scripts/sync-yaml-into-readme.py, don't edit here) -->

```yaml
# ╔══════════════════════════════════════════════════════════════════════╗
# ║   Visual Home Assistant Dashboard  ·  real device images + states    ║
# ╚══════════════════════════════════════════════════════════════════════╝
#
#  To make it yours:
#    1. Install the HACS cards + theme listed in README.md
#    2. Copy the assets/ folder to  /config/www/assets/
#    3. Find & replace every  your_...  entity below with YOUR entity IDs
#       (README.md has a picture table showing what each one controls)
#    4. Replace YOUR_HA_USERNAME (kiosk-mode), or delete the kiosk_mode block
#
#  Tip: in Home Assistant, open the dashboard → ⋮ → Edit → ⋮ → Raw configuration editor
#  and paste this whole file there.
kiosk_mode:
  hide_header: false
  hide_sidebar: false
  user_settings:
    - users:
        - YOUR_HA_USERNAME
      hide_header: false
      hide_sidebar: false
views:
  - type: sections
    sections:
      - type: grid
        cards:
          - clock_style: digital
            clock_size: large
            show_seconds: true
            no_background: true
            type: clock
            grid_options:
              columns: 9
              rows: 3
            face_style: markers
          - type: custom:mushroom-chips-card
            chips:
              - type: entity
                entity: sensor.your_room_temperature
                icon_color: green
                content_info: state
            grid_options:
              columns: 3
              rows: auto
          - type: custom:mushroom-chips-card
            chips:
              - type: entity
                entity: sensor.your_room_humidity
                icon_color: cyan
            grid_options:
              columns: 3
              rows: auto
              font-size: 15px;
        column_span: 2
        theme: Frosted Glass Dark Lite
      - type: grid
        cards:
          - type: conditional
            conditions:
              - condition: state
                entity: input_boolean.your_speaker_control
                state: 'on'
              - condition: state
                entity: switch.your_speaker_power
                state: 'off'
            card:
              type: custom:button-card
              entity: input_boolean.your_speaker_alert
              name: SPEAKER POWER IS OFF
              icon: mdi:speaker-off
              show_name: true
              show_state: false
              show_icon: true
              color_type: card
              aspect_ratio: 4/1
              layout: icon_name
              tap_action:
                action: toggle
              styles:
                card:
                  - background: rgba(220, 50, 50, 0.22)
                  - border: 1px solid rgba(255, 100, 100, 0.65)
                  - border-radius: 16px
                  - animation: blink 3s ease-in-out infinite
                name:
                  - color: '#ff7777'
                  - font-weight: 600
                icon:
                  - color: '#ff7777'
          - type: vertical-stack
            cards:
              - type: conditional
                grid_options:
                  columns: 12
                  rows: 3
                conditions:
                  - condition: state
                    entity: input_boolean.your_speaker_control
                    state: 'on'
                card:
                  type: custom:sonos-card
                  heightPercentage: 60
                  footerHeight: 3.5
                  minWidth: 10
                  player:
                    artworkAsBackground: true
                    hideArtwork: true
                    artworkMinHeight: 1
                    hideArtistAlbum: true
                    hideHeader: false
                    hideEntityName: true
                    hideControlShuffleButton: true
                    hideControlRepeatButton: true
                    hideControlPowerButton: true
                    controlsLargeIcons: false
                    hideVolume: false
                    artworkAsBackgroundBlur: 1
                    hideControls: false
                    hideControlFavoriteButton: true
                    hideControlNextTrackButton: false
                  volumes:
                    hideActivePlayerName: true
                  grouping:
                    compact: true
                    hideVolumes: true
                  groups:
                    compact: true
                  mediaBrowser:
                    hideHeader: true
                    onlyFavorites: true
                    hideActivePlayerName: true
                    favorites:
                      exclude: []
                      topItems: []
                      hideTitleForThumbnailIcons: true
                  search:
                    defaultViewMode: list
                  entityId: media_player.your_speaker
                  entityPlatform: music_assistant
        column_span: 1
      - type: grid
        cards:
          - type: vertical-stack
            cards:
              - type: picture-elements
                image: /local/assets/COP-light-off.png
                aspect_ratio: '3:1'
                elements:
                  - type: image
                    entity: switch.your_cop_light
                    image: /local/assets/COP-light-off.png
                    state_image:
                      'on': /local/assets/COP-light-on.png
                      'off': /local/assets/COP-light-off.png
                    style:
                      top: 50%
                      left: 50%
                      width: 100%
                      transform: translate(-50%, -50%)
                    tap_action:
                      action: toggle
              - type: markdown
                content: '**Ceiling Lights**'
                card_mod:
                  style: |
                    ha-card {
                      background: none;
                      box-shadow: none;
                      border: none;
                      padding: 0;
                      text-align: center;
                      font-size: 15px;
                    }
          - type: vertical-stack
            cards:
              - type: horizontal-stack
                cards:
                  - type: vertical-stack
                    cards:
                      - type: picture-elements
                        image: /local/assets/ceiling-light-off.png
                        aspect_ratio: '1:1'
                        elements:
                          - type: image
                            entity: switch.your_ceiling_light
                            image: /local/assets/ceiling-light-off.png
                            state_image:
                              'on': /local/assets/ceiling-light-on.png
                              'off': /local/assets/ceiling-light-off.png
                            style:
                              top: 50%
                              left: 50%
                              width: 100%
                              transform: translate(-50%, -50%)
                            tap_action:
                              action: toggle
                      - type: markdown
                        content: '**Ceiling Lights**'
                        card_mod:
                          style: |
                            ha-card {
                              background: none;
                              box-shadow: none;
                              border: none;
                              padding: 0;
                              text-align: center;
                              font-size: 15px;
                            }
                  - type: vertical-stack
                    cards:
                      - type: picture-elements
                        image: /local/assets/Chandelier_off.png
                        aspect_ratio: '1:1'
                        elements:
                          - type: image
                            entity: input_boolean.your_chandelier_on
                            image: /local/assets/Chandelier_off.png
                            state_image:
                              'on': /local/assets/Chandelier_on.png
                              'off': /local/assets/Chandelier_off.png
                            style:
                              top: 50%
                              left: 50%
                              width: 100%
                              transform: translate(-50%, -50%)
                            tap_action:
                              action: call-service
                              service: button.press
                              target:
                                entity_id: button.your_chandelier_power
                          - type: icon
                            icon: mdi:tune-variant
                            style:
                              top: 85%
                              left: 50%
                              color: white
                              background: rgba(0, 0, 0, 0.8)
                              border-radius: 50%
                              padding: 12px
                              transform: translate(-50%, -50%)
                            tap_action:
                              action: navigate
                              navigation_path: '#chandelier-controls'
                      - type: markdown
                        content: '**Chandelier**'
                        font-size: 12px;
                        card_mod:
                          style: |
                            ha-card {
                              background: none;
                              box-shadow: none;
                              border: none;
                              padding: 0;
                              text-align: center;
                              font-size: 15px;
                            }
                  - type: vertical-stack
                    cards:
                      - type: picture-elements
                        image: /local/assets/wall-light-off.png
                        aspect_ratio: '1:1'
                        elements:
                          - type: image
                            entity: switch.your_wall_light
                            image: /local/assets/wall-light-off.png
                            state_image:
                              'on': /local/assets/wall-light-on.png
                              'off': /local/assets/wall-light-off.png
                            style:
                              top: 50%
                              left: 50%
                              width: 100%
                              transform: translate(-50%, -50%)
                            tap_action:
                              action: toggle
                      - type: markdown
                        content: '**Wall Lights**'
                        card_mod:
                          style: |
                            ha-card {
                              background: none;
                              box-shadow: none;
                              border: none;
                              padding: 0;
                              text-align: center;
                              font-size: 15px;
                            }
              - type: custom:bubble-card
                card_type: pop-up
                hash: '#chandelier-controls'
                name: Chandelier Controls
                icon: mdi:chandelier
                close_by_clicking_outside: true
                cards:
                  - type: button
                    name: Change Colour
                    icon: mdi:palette
                    show_state: false
                    tap_action:
                      action: call-service
                      service: button.press
                      target:
                        entity_id: button.your_chandelier_colour
                  - type: horizontal-stack
                    cards:
                      - type: button
                        name: Dim
                        icon: mdi:brightness-5
                        show_state: false
                        tap_action:
                          action: call-service
                          service: button.press
                          target:
                            entity_id: button.your_chandelier_dimmer
                      - type: button
                        name: Brighter
                        icon: mdi:brightness-7
                        show_state: false
                        tap_action:
                          action: call-service
                          service: button.press
                          target:
                            entity_id: button.your_chandelier_brighter
        column_span: 1
        theme: Frosted Glass Dark Lite
      - type: grid
        cards:
          - type: vertical-stack
            cards:
              - type: picture-elements
                image: /local/assets/AC-off.png
                aspect_ratio: '3:1'
                elements:
                  - type: image
                    entity: climate.your_ac
                    image: /local/assets/AC-off.png
                    state_image:
                      cool: /local/assets/AC-on.png
                      'off': /local/assets/AC-off.png
                    style:
                      top: 50%
                      left: 50%
                      width: 100%
                      transform: translate(-50%, -50%)
                    tap_action:
                      action: call-service
                      service: script.your_ac_toggle
                  - type: conditional
                    conditions:
                      - entity: climate.your_ac
                        state: cool
                    elements:
                      - type: state-label
                        entity: climate.your_ac
                        attribute: temperature
                        prefix: '❄ '
                        suffix: °
                        style:
                          top: 25%
                          left: 95%
                          transform: translate(-80%, -50%)
                          color: '#eafaff'
                          font-size: 17px
                          font-weight: 600
                          letter-spacing: 0.5px
                          padding: 7px 7px
                          border-radius: 20px
                          background: rgba(32, 43, 52, 0.85)
                          box-shadow: >
                            5px 5px 10px #000000aa, -2px -2px 5px #ffffff22,
                            inset 0 1px 1px #ffffff30
                        tap_action:
                          action: fire-dom-event
                          browser_mod:
                            service: browser_mod.popup
                            data:
                              title: AC Temperature
                              content:
                                type: thermostat
                                entity: climate.your_ac
              - type: markdown
                content: '**Air Conditioning**'
                card_mod:
                  style: |
                    ha-card {
                      background: none;
                      box-shadow: none;
                      border: none;
                      padding: 0;
                      text-align: center;
                      font-size: 15px;
                    }
          - type: horizontal-stack
            cards:
              - type: vertical-stack
                cards:
                  - type: picture-elements
                    image: /local/assets/speaker-off.png
                    aspect_ratio: '1:1'
                    elements:
                      - type: image
                        entity: switch.your_speaker_power
                        image: /local/assets/speaker-off.png
                        state_image:
                          'on': /local/assets/speaker-on.png
                          'off': /local/assets/speaker-off.png
                        style:
                          top: 50%
                          left: 50%
                          width: 100%
                          transform: translate(-50%, -50%)
                        tap_action:
                          action: toggle
                  - type: markdown
                    content: '**Speaker**'
                    card_mod:
                      style: |
                        ha-card {
                          background: none;
                          box-shadow: none;
                          border: none;
                          padding: 0;
                          text-align: center;
                          font-size: 15px;
                        }
              - type: vertical-stack
                cards:
                  - type: picture-elements
                    image: /local/assets/nuuk_fan_off.png
                    aspect_ratio: '1:1'
                    elements:
                      - type: conditional
                        conditions:
                          - entity: input_boolean.your_fan_on
                            state: 'off'
                        elements:
                          - type: image
                            image: /local/assets/nuuk_fan_off.png
                            style:
                              top: 50%
                              left: 50%
                              width: 100%
                              transform: translate(-50%, -50%)
                            tap_action:
                              action: call-service
                              service: button.press
                              target:
                                entity_id: button.your_fan_power
                      - type: conditional
                        conditions:
                          - entity: input_boolean.your_fan_on
                            state: 'on'
                        elements:
                          - type: image
                            image: /local/assets/nuuk_fan_on_airflow.png
                            style:
                              top: 50%
                              left: 50%
                              width: 100%
                              transform: translate(-50%, -50%)
                            tap_action:
                              action: call-service
                              service: button.press
                              target:
                                entity_id: button.your_fan_power
                      - type: conditional
                        conditions:
                          - entity: input_boolean.your_lamp_on
                            state: 'on'
                        elements:
                          - type: image
                            image: /local/assets/nuuk_lamp_on.png
                            style:
                              top: 50%
                              left: 50%
                              width: 100%
                              transform: translate(-50%, -50%)
                            tap_action:
                              action: none
                      - type: icon
                        icon: mdi:power
                        style:
                          top: 12%
                          right: 12%
                          color: white
                          background: rgba(0,0,0,0.75)
                          border-radius: 50%
                          padding: 9px
                          transform: translate(50%, -50%)
                        tap_action:
                          action: call-service
                          service: script.your_fan_power_toggle
                      - type: icon
                        icon: mdi:lightbulb
                        style:
                          top: 28%
                          right: 12%
                          color: white
                          background: rgba(0,0,0,0.75)
                          border-radius: 50%
                          padding: 9px
                          transform: translate(50%, -50%)
                        tap_action:
                          action: call-service
                          service: script.your_lamp_toggle
                      - type: icon
                        icon: mdi:autorenew
                        style:
                          top: 44%
                          right: 12%
                          color: white
                          background: rgba(0,0,0,0.75)
                          border-radius: 50%
                          padding: 9px
                          transform: translate(50%, -50%)
                        tap_action:
                          action: call-service
                          service: button.press
                          target:
                            entity_id: button.your_fan_mode
                      - type: icon
                        icon: mdi:fan-speed-2
                        style:
                          top: 60%
                          right: 12%
                          color: white
                          background: rgba(0,0,0,0.75)
                          border-radius: 50%
                          padding: 9px
                          transform: translate(50%, -50%)
                        tap_action:
                          action: call-service
                          service: button.press
                          target:
                            entity_id: button.your_fan_speed
                      - type: icon
                        icon: mdi:arrow-left-right
                        style:
                          top: 76%
                          right: 12%
                          color: white
                          background: rgba(0,0,0,0.75)
                          border-radius: 50%
                          padding: 9px
                          transform: translate(50%, -50%)
                        tap_action:
                          action: call-service
                          service: button.press
                          target:
                            entity_id: button.your_fan_swing
                  - type: markdown
                    content: '**Fan**'
                    card_mod:
                      style: |
                        ha-card {
                          background: none;
                          box-shadow: none;
                          border: none;
                          padding: 0;
                          text-align: center;
                          font-size: 15px;
                        }
        column_span: 1
      - type: grid
        cards:
          - type: vertical-stack
            cards:
              - type: custom:button-card
                name: Aquarium
                show_icon: false
                show_state: false
                variables:
                  title_font_size: 16px
                styles:
                  card:
                    - background: none
                    - box-shadow: none
                    - border: none
                    - padding: 0
                    - margin: 0
                  name:
                    - font-size: '[[[ return variables.title_font_size; ]]]'
                    - font-weight: 600
                    - text-align: center
                    - justify-self: center
                    - width: 100%
                    - color: var(--primary-text-color)
              - type: custom:button-card
                entity: switch.your_aquarium_led_strip
                triggers_update:
                  - switch.your_aquarium_led_strip
                  - switch.your_aquarium_lights
                  - switch.your_aquarium_filter
                  - switch.your_aquarium_filter_2
                  - sensor.your_aquarium_water_temperature
                show_name: false
                show_icon: false
                show_state: false
                aspect_ratio: 3/2
                tap_action:
                  action: none
                styles:
                  card:
                    - background-color: black
                    - background-repeat: no-repeat
                    - background-position: center
                    - background-size: contain
                    - border-radius: 18px
                    - overflow: hidden
                    - padding: 0
                    - box-shadow: none
                    - background-image: |
                        [[[
                          const strip =
                            states['switch.your_aquarium_led_strip']?.state === 'on';

                          const tubes =
                            states['switch.your_aquarium_lights']?.state === 'on';

                          if (strip && tubes) {
                            return "url('/local/assets/Aquarium-all-on.jpeg')";
                          }

                          if (strip && !tubes) {
                            return "url('/local/assets/Aquarium-strip-on.jpeg')";
                          }

                          if (!strip && tubes) {
                            return "url('/local/assets/Aquarium-lights-on.jpeg')";
                          }

                          return "url('/local/assets/Aquarium-off.jpeg')";
                        ]]]
                  grid:
                    - grid-template-areas: '"temperature" "strip" "tubes" "pump"'
                    - grid-template-columns: 1fr
                    - grid-template-rows: 1fr 1fr 1fr 1fr
                  custom_fields:
                    temperature:
                      - position: absolute
                      - top: 3%
                      - left: 3%
                      - z-index: 2
                    strip:
                      - position: absolute
                      - top: 18%
                      - right: 3%
                      - width: 42px
                      - z-index: 2
                    tubes:
                      - position: absolute
                      - top: 35%
                      - right: 3%
                      - width: 42px
                      - z-index: 2
                    pump:
                      - position: absolute
                      - top: 52%
                      - right: 3%
                      - width: 42px
                      - z-index: 2
                custom_fields:
                  temperature:
                    card:
                      type: custom:button-card
                      entity: sensor.your_aquarium_water_temperature
                      triggers_update:
                        - sensor.your_aquarium_water_temperature
                      show_icon: false
                      show_name: false
                      show_state: false
                      show_label: true
                      tap_action:
                        action: none
                      label: |
                        [[[
                          const temp = states['sensor.your_aquarium_water_temperature']?.state;

                          if (
                            temp === undefined ||
                            temp === null ||
                            temp === 'unknown' ||
                            temp === 'unavailable'
                          ) {
                            return 'Water Temp --';
                          }

                          const value = Number(temp);

                          if (!Number.isFinite(value)) {
                            return 'Water Temp --';
                          }

                          return `Water Temp ${value.toFixed(1)}°C`;
                        ]]]
                      styles:
                        card:
                          - background: rgba(0,0,0,0.72)
                          - border-radius: 12px
                          - padding: 8px 12px
                          - box-shadow: none
                          - width: auto
                        label:
                          - color: '#ffffff'
                          - font-size: 13px
                          - font-weight: 600
                          - white-space: nowrap
                  strip:
                    card:
                      type: custom:button-card
                      entity: switch.your_aquarium_led_strip
                      triggers_update:
                        - switch.your_aquarium_led_strip
                      icon: mdi:led-strip-variant
                      show_name: false
                      show_state: false
                      tap_action:
                        action: toggle
                      state:
                        - value: 'on'
                          styles:
                            icon:
                              - color: '#ffb74d'
                        - value: 'off'
                          styles:
                            icon:
                              - color: '#ffffff'
                      styles:
                        card:
                          - background: rgba(0,0,0,0.8)
                          - border-radius: 50%
                          - width: 42px
                          - height: 42px
                          - padding: 8px
                          - box-shadow: none
                        icon:
                          - width: 22px
                  tubes:
                    card:
                      type: custom:button-card
                      entity: switch.your_aquarium_lights
                      triggers_update:
                        - switch.your_aquarium_lights
                      icon: mdi:lightbulb-group
                      show_name: false
                      show_state: false
                      tap_action:
                        action: toggle
                      state:
                        - value: 'on'
                          styles:
                            icon:
                              - color: '#80d8ff'
                        - value: 'off'
                          styles:
                            icon:
                              - color: '#ffffff'
                      styles:
                        card:
                          - background: rgba(0,0,0,0.8)
                          - border-radius: 50%
                          - width: 42px
                          - height: 42px
                          - padding: 8px
                          - box-shadow: none
                        icon:
                          - width: 22px
                  pump:
                    card:
                      type: custom:button-card
                      entity: switch.your_aquarium_filter
                      triggers_update:
                        - switch.your_aquarium_filter_2
                      icon: mdi:air-filter
                      show_name: false
                      show_state: false
                      tap_action:
                        action: toggle
                      state:
                        - value: 'on'
                          styles:
                            icon:
                              - color: '#69f0ae'
                        - value: 'off'
                          styles:
                            icon:
                              - color: '#ffffff'
                      styles:
                        card:
                          - background: rgba(0,0,0,0.8)
                          - border-radius: 50%
                          - width: 42px
                          - height: 42px
                          - padding: 8px
                          - box-shadow: none
                        icon:
                          - width: 22px
              - type: grid
                columns: 4
                square: false
                cards:
                  - type: custom:mushroom-light-card
                    entity: light.your_aquarium_light_1
                    name: Light 1
                    use_light_color: true
                    show_brightness_control: true
                    show_color_control: true
                    collapsible_controls: true
                    tap_action:
                      action: toggle
                  - type: custom:mushroom-light-card
                    entity: light.your_aquarium_light_2
                    name: Light 2
                    use_light_color: true
                    show_brightness_control: true
                    show_color_control: true
                    collapsible_controls: true
                    tap_action:
                      action: toggle
                  - type: custom:mushroom-light-card
                    entity: light.your_aquarium_light_3
                    name: Light 3
                    use_light_color: true
                    show_brightness_control: true
                    show_color_control: true
                    collapsible_controls: true
                    tap_action:
                      action: toggle
                  - type: custom:mushroom-light-card
                    entity: light.your_aquarium_light_4
                    name: Light 4
                    use_light_color: true
                    show_brightness_control: true
                    show_color_control: true
                    collapsible_controls: true
                    tap_action:
                      action: toggle
    badges:
      - type: custom:button-card
        entity: input_boolean.your_guest_mode
        name: Guest Mode
        icon: mdi:account-group
        show_icon: false
        show_state: false
        tap_action:
          action: toggle
        styles:
          card:
            - background: |
                [[[
                  return entity.state === 'on'
                    ? 'rgba(103, 58, 183, 0.28)'
                    : 'rgba(22, 25, 31, 0.72)';
                ]]]
            - backdrop-filter: blur(16px)
            - -webkit-backdrop-filter: blur(16px)
            - border: |
                [[[
                  return entity.state === 'on'
                    ? '1px solid rgba(160, 120, 255, 0.65)'
                    : '1px solid rgba(255, 255, 255, 0.16)';
                ]]]
            - border-radius: 16px
            - box-shadow: |
                [[[
                  return entity.state === 'on'
                    ? '0 0 12px rgba(103, 58, 183, 0.25), inset 0 1px 0 rgba(255,255,255,0.12)'
                    : '0 6px 18px rgba(0,0,0,0.25), inset 0 1px 0 rgba(255,255,255,0.07)';
                ]]]
            - padding: 8px
            - transition: all 0.25s ease
          name:
            - color: var(--primary-text-color)
            - font-size: 14px
            - font-weight: 600
            - letter-spacing: 0.3px
          icon:
            - color: |
                [[[
                  return entity.state === 'on'
                    ? '#c5a6ff'
                    : 'var(--accent-color)';
                ]]]
      - type: custom:button-card
        entity: input_boolean.your_away_mode
        name: Away Mode
        show_icon: false
        show_state: false
        tap_action:
          action: toggle
          confirmation:
            text: Are you sure you want to change Away Mode?
        styles:
          card:
            - background: |
                [[[
                  return entity.state === 'on'
                    ? 'rgba(220, 50, 50, 0.22)'
                    : 'rgba(22, 25, 31, 0.72)';
                ]]]
            - backdrop-filter: blur(16px)
            - -webkit-backdrop-filter: blur(16px)
            - border: |
                [[[
                  return entity.state === 'on'
                    ? '1px solid rgba(255, 100, 100, 0.65)'
                    : '1px solid rgba(255, 255, 255, 0.16)';
                ]]]
            - border-radius: 16px
            - box-shadow: |
                [[[
                  return entity.state === 'on'
                    ? '0 0 12px rgba(220, 50, 50, 0.25), inset 0 1px 0 rgba(255,255,255,0.12)'
                    : '0 6px 18px rgba(0,0,0,0.25), inset 0 1px 0 rgba(255,255,255,0.07)';
                ]]]
            - padding: 8px
            - transition: all 0.25s ease
          name:
            - color: var(--primary-text-color)
            - font-size: 14px
            - font-weight: 600
            - letter-spacing: 0.3px
      - type: custom:button-card
        entity: input_boolean.your_speaker_control
        name: Speaker Control
        show_icon: false
        show_state: false
        tap_action:
          action: toggle
        styles:
          card:
            - background: |
                [[[
                  return entity.state === 'on'
                    ? 'rgba(0, 150, 160, 0.24)'
                    : 'rgba(22, 25, 31, 0.72)';
                ]]]
            - backdrop-filter: blur(16px)
            - -webkit-backdrop-filter: blur(16px)
            - border: |
                [[[
                  return entity.state === 'on'
                    ? '1px solid rgba(80, 220, 220, 0.6)'
                    : '1px solid rgba(255, 255, 255, 0.16)';
                ]]]
            - border-radius: 16px
            - box-shadow: |
                [[[
                  return entity.state === 'on'
                    ? '0 0 12px rgba(0, 190, 200, 0.22), inset 0 1px 0 rgba(255,255,255,0.12)'
                    : '0 6px 18px rgba(0,0,0,0.25), inset 0 1px 0 rgba(255,255,255,0.07)';
                ]]]
            - padding: 8px
            - transition: all 0.25s ease
          name:
            - color: var(--primary-text-color)
            - font-size: 14px
            - font-weight: 600
            - letter-spacing: 0.3px
      - type: custom:button-card
        entity: switch.your_below_staircase_light
        name: Below staircase
        show_icon: false
        show_state: false
        tap_action:
          action: toggle
        styles:
          card:
            - background: |
                [[[
                  return entity.state === 'on'
                    ? 'rgba(220, 50, 50, 0.22)'
                    : 'rgba(22, 25, 31, 0.72)';
                ]]]
            - backdrop-filter: blur(16px)
            - -webkit-backdrop-filter: blur(16px)
            - border: |
                [[[
                  return entity.state === 'on'
                    ? '1px solid rgba(255, 100, 100, 0.65)'
                    : '1px solid rgba(255, 255, 255, 0.16)';
                ]]]
            - border-radius: 16px
            - box-shadow: |
                [[[
                  return entity.state === 'on'
                    ? '0 0 12px rgba(220, 50, 50, 0.25), inset 0 1px 0 rgba(255,255,255,0.12)'
                    : '0 6px 18px rgba(0,0,0,0.25), inset 0 1px 0 rgba(255,255,255,0.07)';
                ]]]
            - padding: 8px
            - transition: all 0.25s ease
          name:
            - color: var(--primary-text-color)
            - font-size: 14px
            - font-weight: 600
            - letter-spacing: 0.3px
```

<!-- YAML:END -->

---

## 🎨 Make it yours

- 📸 **Use your own pictures.** Take a photo of your device (or make one with AI) on a **black background**, once off and once on. Save the pair into `/config/www/assets/` and change the file names in the YAML.
- 🔁 **Add another device.** Copy any picture tile (a `custom:button-card` with `state_image:`), change the `entity:` and both image paths.
- 🧹 **Remove a device.** Delete its card block from the YAML.

---

## 🛠️ Troubleshooting

| Problem | Fix |
|---|---|
| `Custom element doesn't exist: button-card` (or mushroom, bubble...) | Install that card in HACS, then hard-refresh the browser (Ctrl/Cmd + Shift + R) |
| Pictures are broken or blank | The files must be in **`/config/www/assets/`**. Restart HA once if you just created `www` |
| Picture never switches to "on" | The `entity:` on that tile is wrong, or the device reports a state other than `on` |
| "Entity not available" | You haven't replaced that `your_...` placeholder yet |
| Theme looks wrong | Install **Frosted Glass Dark Lite** from HACS → Themes and restart |
| AC pop-up doesn't open | Install the **browser_mod** integration and register your browser |

---

## 📁 Files in this folder

```text
visual-dashboard/
├── 📄 visual-dashboard.yaml   ← the dashboard (paste into the raw configuration editor)
├── 🖼️ assets/                 ← device pictures → copy to /config/www/assets/
├── 🖼️ images/                 ← graphics for this page
└── 📜 ASSET-LICENSE.md        ← who may reuse the pictures
```

> 📜 The YAML is MIT-licensed. The pictures in `assets/` have their own terms: see [ASSET-LICENSE.md](ASSET-LICENSE.md).

---

<div align="center">

**Built your own version?** Show it off in the video comments! 🙌

[![Buy Me a Coffee](https://img.shields.io/badge/☕_Buy_me_a_coffee-support_the_channel-FFDD00?style=for-the-badge&labelColor=313F40)](https://buymeacoffee.com/automateverything)

[⬅️ Back to all projects](../README.md)

</div>
