<div align="center">

<img src="images/banner.svg" alt="DIY Alarm Keypad built on the M5Stack Dial" width="100%">

<br>

![ESPHome](https://img.shields.io/badge/ESPHome-2024.8%2B-000000?style=for-the-badge&logo=esphome&logoColor=white)
![Home Assistant](https://img.shields.io/badge/Home%20Assistant-ready-18BCF2?style=for-the-badge&logo=homeassistant&logoColor=white)
![M5Stack Dial](https://img.shields.io/badge/M5Stack-Dial%20(ESP32--S3)-FF6A13?style=for-the-badge)
![LVGL](https://img.shields.io/badge/UI-LVGL-343434?style=for-the-badge)
![License](https://img.shields.io/badge/license-MIT-3DDC84?style=for-the-badge)

**▶️ Watch the video:** *link coming soon*

### 📋 Get the YAML

[![Copy the YAML](https://img.shields.io/badge/📋_Copy_the_YAML-below_↓-00BCD4?style=for-the-badge)](#-the-complete-yaml)
[![Open the YAML file](https://img.shields.io/badge/📄_Open_the_file-m5stack--dial--alarm--keypad.yaml-FF6A13?style=for-the-badge)](m5stack-dial-alarm-keypad.yaml)
[![Raw YAML](https://img.shields.io/badge/⬇️_Raw_/_download-plain_text-343434?style=for-the-badge)](https://raw.githubusercontent.com/AutomateEverything1010/automate-everything-ha/main/m5stack-dial-alarm-keypad/m5stack-dial-alarm-keypad.yaml)

[What it does](#-what-it-does) ·
[The YAML](#-the-complete-yaml) ·
[What you need](#-what-you-need) ·
[Setup in 6 steps](#-setup-in-6-steps) ·
[Make it yours](#%EF%B8%8F-make-it-yours) ·
[Troubleshooting](#-troubleshooting)

</div>

---

## ✨ What it does

A little round touchscreen on the wall that works as a **PIN keypad for your Home Assistant security modes**, so you don't need to open your phone.

| | Feature | How it works |
|:-:|---|---|
| 🕒 | **Clock screen** | Time comes from Home Assistant, with a cyan ring that counts the seconds |
| 🏠 | **Home Modes menu** | Tap the clock → toggle **Away Mode** or **Maid Mode**. A button turns **yellow** when that mode is ON |
| 🔢 | **PIN protected** | Every change needs your 4-digit PIN. Digits show as `* *`, with a beep for every key |
| 🚨 | **Night Mode alert** | When Home Assistant starts a grace period, the Dial turns **red and beeps** until you enter the PIN |
| ⏱️ | **Auto-return** | Leave it alone for 2 minutes and it goes back to the clock |

<div align="center">
<img src="images/screen-flow.svg" alt="Screen flow: clock, home modes, PIN pad, confirmation and the red Night Mode alert" width="100%">
</div>

### 🧩 How the pieces fit together

The Dial is just the **keypad and display**. It flips helpers in Home Assistant, and **your own automations** decide what each mode actually does.

```mermaid
flowchart LR
    subgraph DIAL["🟠 M5Stack Dial (this YAML)"]
        UI["🖥️ Screens + PIN pad"]
        BZ["🔊 Buzzer"]
    end

    subgraph HA["🏠 Home Assistant"]
        H1["🔘 Away Mode helper"]
        H2["🔘 Maid Mode helper"]
        H3["🔘 Night Mode helper"]
        H4["🔘 Grace period helper"]
        AUTO["⚙️ Your automations"]
    end

    UI -->|"correct PIN → turn ON / OFF"| H1 & H2 & H3
    H1 & H2 -->|"state → yellow button"| UI
    H4 -->|"ON → red screen"| UI
    H4 -.->|"ON → beep"| BZ
    H1 & H2 & H3 --> AUTO
    AUTO -->|"starts the grace period"| H4
```

---

## 🛒 What you need

| | Item | Notes |
|:-:|---|---|
| 🟠 | **M5Stack Dial** | ESP32-S3, 1.28″ round 240×240 touchscreen, buzzer, rotary ring (the ring isn't used in this version) |
| 🔌 | **USB-C data cable** | Only needed for the very first flash. After that, updates go over Wi-Fi |
| 🏠 | **Home Assistant** | With the **ESPHome Builder** add-on (or ESPHome on your computer), version **2024.8 or newer** |
| 📶 | **2.4 GHz Wi-Fi** | The ESP32-S3 can't use 5 GHz networks |

---

## 🚀 Setup in 6 steps

### 1️⃣ Create the four helpers in Home Assistant

**Settings → Devices & services → Helpers → ➕ Create helper → Toggle.** Create these four:

| Helper name | Entity ID it creates | What it's for |
|---|---|---|
| `Away Mode` | `input_boolean.away_mode` | Button 1 on the Dial |
| `Maid Mode` | `input_boolean.maid_mode` | Button 2 on the Dial |
| `Night Mode` | `input_boolean.night_mode` | Turned **OFF** by the PIN on the red screen |
| `Night Alarm Grace Active` | `input_boolean.night_alarm_grace_active` | When **ON**, the Dial shows the red screen and beeps |

> 💡 Prefer YAML? Paste [`home-assistant/helpers.yaml`](home-assistant/helpers.yaml) into your `configuration.yaml` instead.
> Already have helpers with other names? Keep them, and change the entity IDs in step 4.

### 2️⃣ Add a new device in ESPHome

1. Open **ESPHome Builder** → **➕ New device** → **Continue** → give it a name (e.g. `alarm-keypad-dial`)
2. Choose **ESP32-S3** → **Skip** (don't install yet)
3. Click **Edit** on the new device, **delete everything**, and paste in **[the complete YAML](#-the-complete-yaml)** (use the copy button in its top-right corner)

> 🔑 Before you delete it, **copy the `key:` value** ESPHome generated under `api: encryption:`. You'll need it in the next step.

### 3️⃣ Add your secrets

In ESPHome Builder click **⋮ → Secrets** (top right) and add these lines with **your own** values. The template is in [`secrets.example.yaml`](secrets.example.yaml).

```yaml
wifi_ssid: "YOUR_WIFI_NAME"
wifi_password: "YOUR_WIFI_PASSWORD"
api_encryption_key: "PASTE_THE_KEY_FROM_STEP_2"
ota_password: "CHOOSE_A_LONG_RANDOM_PASSWORD"
keypad_pin: "1369"   # ⚠️ only digits on the keypad: 1, 3, 6, 9
```

> 🔒 Your real PIN and passwords **only** live in `secrets.yaml`. The main YAML never contains them, so you can share it safely.

### 4️⃣ Edit the ✏️ YOUR SETTINGS block

Everything you might want to change is **in one block at the top of the YAML**. You don't need to touch anything below it.

```yaml
substitutions:
  device_name: alarm-keypad-dial
  friendly_name: Alarm Keypad Dial

  away_entity: input_boolean.away_mode          # 👈 your helpers
  maid_entity: input_boolean.maid_mode
  night_entity: input_boolean.night_mode
  grace_entity: input_boolean.night_alarm_grace_active

  mode_1_name: AWAY MODE                        # 👈 button text
  mode_2_name: MAID MODE
  ...
```

### 5️⃣ Flash it

1. Plug the Dial into your computer with the USB-C cable
2. In ESPHome Builder click **Install → Plug into this computer** (the first install takes a few minutes, because it downloads the fonts and compiles LVGL)
3. When it says **"Installation complete"**, the Dial reboots and shows the clock 🎉

After this, every future change is installed **wirelessly** (Install → Wirelessly).

### 6️⃣ ⚠️ Let the Dial control Home Assistant (don't skip this!)

Home Assistant will find the new device. Click **Configure** and add it. Then:

**Settings → Devices & services → ESPHome → your Dial → ⚙️ Configure →**
✅ **"Allow the device to perform Home Assistant actions"**

> Without this switch, the PIN is accepted but **nothing changes** in Home Assistant.

---

## 📋 The complete YAML

This is the whole file, ready to paste into ESPHome. Hover over it and click the **copy button** in the top-right corner.

> ✏️ You only need to change the **YOUR SETTINGS** block at the top. 🔒 Your Wi-Fi, keys and PIN go in `secrets.yaml` (step 3 above), never in this file.

<!-- YAML:START (auto-generated from m5stack-dial-alarm-keypad.yaml by scripts/sync-yaml-into-readme.py, don't edit here) -->

```yaml
# ╔══════════════════════════════════════════════════════════════════════╗
# ║   DIY Home Assistant Alarm Keypad  ·  M5Stack Dial + ESPHome + LVGL  ║
# ╚══════════════════════════════════════════════════════════════════════╝
#
#  What it does
#    🕒  Clock screen (time comes from Home Assistant) with a seconds ring
#    👆  Tap it → "Home Modes" menu → toggle Away / Maid mode with a PIN
#    🚨  Red Night Mode screen + buzzer while Home Assistant runs a grace period
#    ⏱️  Goes back to the clock after 2 minutes without a touch
#
#  To make it yours you only need to:
#    1. Edit the  ✏️ YOUR SETTINGS  block just below
#    2. Put your Wi-Fi, PIN and keys in secrets.yaml  (copy secrets.example.yaml)
#    3. Create the 4 helpers in Home Assistant          (see home-assistant/helpers.yaml)
#
#  Everything under  "⚙️ HARDWARE"  and below works as-is on an M5Stack Dial.
#  Step-by-step guide: README.md in this folder.


# ════════════════════════════════════════════════════════════════════════
#  ✏️ YOUR SETTINGS: change these to match your home
# ════════════════════════════════════════════════════════════════════════
substitutions:

  # ── Device ────────────────────────────────────────────────────────────
  device_name: alarm-keypad-dial          # lowercase letters, numbers and dashes only
  friendly_name: Alarm Keypad Dial        # the name you'll see in Home Assistant

  # ── Your Home Assistant helpers (Toggle / input_boolean) ──────────────
  away_entity: input_boolean.away_mode                    # button 1
  maid_entity: input_boolean.maid_mode                    # button 2
  night_entity: input_boolean.night_mode                  # turned OFF by the PIN on the red screen
  grace_entity: input_boolean.night_alarm_grace_active    # ON = show the red screen + beep

  # ── Text on the two mode buttons ──────────────────────────────────────
  mode_1_name: AWAY MODE
  mode_2_name: MAID MODE

  # ── The four keys on the PIN pad ──────────────────────────────────────
  #    ⚠️ Your PIN (in secrets.yaml) can only use these four digits!
  key_top_left: "1"
  key_top_right: "3"
  key_bottom_left: "6"
  key_bottom_right: "9"

  # ── Behaviour ─────────────────────────────────────────────────────────
  idle_timeout_ms: "120000"               # back to the clock after 2 min (milliseconds)

  # ── 🔒 Your PIN is NOT typed here: it is read from secrets.yaml ───────
  keypad_pin: !secret keypad_pin


# ════════════════════════════════════════════════════════════════════════
#  📡 CONNECTIVITY: Wi-Fi, Home Assistant API, over-the-air updates
#     All private values come from secrets.yaml, never from this file.
# ════════════════════════════════════════════════════════════════════════
esphome:
  name: ${device_name}
  friendly_name: ${friendly_name}

  on_boot:
    priority: -100
    then:
      - lambda: |-
          id(page) = 0;
          id(last_touch_ms) = millis();
      - lvgl.page.show: clock_page

esp32:
  board: esp32-s3-devkitc-1
  framework:
    type: esp-idf

logger:

api:
  encryption:
    key: !secret api_encryption_key

ota:
  - platform: esphome
    password: !secret ota_password

wifi:
  ssid: !secret wifi_ssid
  password: !secret wifi_password


# ════════════════════════════════════════════════════════════════════════
#  🧠 MEMORY: small variables the keypad keeps track of
# ════════════════════════════════════════════════════════════════════════
#  page          0 = clock · 1 = modes · 2 = PIN · 3 = confirmation · 4 = night
#  selected_mode 0 = mode 1 (away) · 1 = mode 2 (maid) · 2 = disarm night
globals:
  - id: page
    type: int
    initial_value: "0"

  - id: selected_mode
    type: int
    initial_value: "0"

  - id: pin_buffer
    type: std::string
    initial_value: '""'

  - id: last_touch_ms
    type: uint32_t
    initial_value: "0"


# ════════════════════════════════════════════════════════════════════════
#  🔤 FONTS: Montserrat, downloaded automatically from Google Fonts
# ════════════════════════════════════════════════════════════════════════
font:
  - file: "gfonts://Montserrat@700"
    id: clock_bold
    size: 44
    bpp: 4

  - file: "gfonts://Montserrat@600"
    id: clock_period_font
    size: 16
    bpp: 4

  - file: "gfonts://Montserrat@500"
    id: montserrat_12
    size: 12
    bpp: 4

  - file: "gfonts://Montserrat@500"
    id: montserrat_14
    size: 14
    bpp: 4

  - file: "gfonts://Montserrat@600"
    id: montserrat_16
    size: 16
    bpp: 4

  - file: "gfonts://Montserrat@600"
    id: montserrat_20
    size: 20
    bpp: 4

  - file: "gfonts://Montserrat@700"
    id: montserrat_22
    size: 22
    bpp: 4

  - file: "gfonts://Montserrat@700"
    id: montserrat_24
    size: 24
    bpp: 4

  - file: "gfonts://Montserrat@700"
    id: montserrat_28
    size: 28
    bpp: 4

  - file: "gfonts://Montserrat@700"
    id: montserrat_36
    size: 36
    bpp: 4


# ════════════════════════════════════════════════════════════════════════
#  ⚙️ HARDWARE: M5Stack Dial pins (no changes needed)
# ════════════════════════════════════════════════════════════════════════
output:
  - platform: ledc
    pin: GPIO3
    id: buzzer

rtttl:
  output: buzzer

switch:
  - platform: gpio
    pin: GPIO9
    id: backlight
    restore_mode: ALWAYS_ON

spi:
  clk_pin: GPIO6
  mosi_pin: GPIO5

i2c:
  id: bus_a
  sda: GPIO11
  scl: GPIO12

touchscreen:
  - platform: ft63x6
    id: touch
    i2c_id: bus_a
    address: 0x38
    on_touch:
      then:
        - lambda: |-
            id(last_touch_ms) = millis();

        # Tapping the clock opens the Home Modes menu
        - if:
            condition:
              lambda: "return id(page) == 0;"
            then:
              - lambda: |-
                  id(page) = 1;
              - lvgl.page.show: modes_page

display:
  - platform: ili9xxx
    model: gc9a01a
    id: screen
    cs_pin: GPIO7
    dc_pin: GPIO4
    reset_pin: GPIO8
    invert_colors: true
    dimensions:
      width: 240
      height: 240


# ════════════════════════════════════════════════════════════════════════
#  🖥️ SCREENS: built with LVGL
#     clock_page → modes_page → pin_page → confirmation_page
#     night_page appears on its own when the grace helper turns ON
# ════════════════════════════════════════════════════════════════════════
lvgl:
  displays:
    - screen

  touchscreens:
    - touch

  pages:
    # ── ① Clock ───────────────────────────────────────────────────────
    - id: clock_page
      bg_color: 0x000000
      widgets:
        - arc:
            id: seconds_ring
            width: 210
            height: 210
            align: CENTER
            arc_width: 6
            min_value: 0
            max_value: 60
            value: 0
            indicator:
              arc_color: 0x00BCD4
              arc_width: 6

        - label:
            id: clock_lbl
            text: "12:00"
            text_color: 0xFFFFFF
            text_font: clock_bold
            align: CENTER
            x: 0
            y: -8

        - label:
            id: clock_period
            text: "AM"
            text_color: 0xFFFFFF
            text_font: clock_period_font
            align: CENTER
            x: 0
            y: 30

        - label:
            text: "TOUCH TO CONTINUE"
            text_color: 0xFFFFFF
            text_font: montserrat_12
            align: CENTER
            y: 65

    # ── ② Home Modes menu ─────────────────────────────────────────────
    - id: modes_page
      bg_color: 0x000000
      widgets:
        - label:
            text: "HOME MODES"
            text_color: 0x00BCD4
            text_font: montserrat_20
            align: CENTER
            y: -78

        - button:
            id: away_button
            align: CENTER
            y: -25
            width: 190
            height: 54
            bg_color: 0x303030
            widgets:
              - label:
                  id: away_button_lbl
                  text: "${mode_1_name}: OFF"
                  text_font: montserrat_16
                  text_color: 0xFFFFFF
                  align: CENTER
            on_click:
              - lambda: |-
                  id(selected_mode) = 0;
                  id(pin_buffer).clear();
                  id(page) = 2;
              - lvgl.label.update:
                  id: pin_title
                  text: "${mode_1_name}"
              - lvgl.label.update:
                  id: pin_display
                  text: "----"
              - lvgl.page.show: pin_page

        - button:
            id: maid_button
            align: CENTER
            y: 35
            width: 190
            height: 54
            bg_color: 0x303030
            widgets:
              - label:
                  id: maid_button_lbl
                  text: "${mode_2_name}: OFF"
                  text_font: montserrat_16
                  text_color: 0xFFFFFF
                  align: CENTER
            on_click:
              - lambda: |-
                  id(selected_mode) = 1;
                  id(pin_buffer).clear();
                  id(page) = 2;
              - lvgl.label.update:
                  id: pin_title
                  text: "${mode_2_name}"
              - lvgl.label.update:
                  id: pin_display
                  text: "----"
              - lvgl.page.show: pin_page

        - label:
            text: "TOUCH CLOCK TO RETURN"
            text_color: 0x777777
            text_font: montserrat_12
            align: CENTER
            y: 91

    # ── ③ PIN pad ─────────────────────────────────────────────────────
    - id: pin_page
      bg_color: 0x000000
      widgets:
        - label:
            id: pin_title
            text: "${mode_1_name}"
            text_color: 0x00BCD4
            text_font: montserrat_20
            align: CENTER
            y: -88

        - label:
            text: "Enter PIN"
            text_color: 0xFFFFFF
            text_font: montserrat_14
            align: CENTER
            y: -62

        - label:
            id: pin_display
            text: "----"
            text_color: 0xFFFFFF
            text_font: montserrat_28
            align: CENTER
            y: -35

        - button:
            align: CENTER
            x: -43
            y: 8
            width: 76
            height: 40
            widgets:
              - label:
                  text: "${key_top_left}"
                  text_font: montserrat_20
                  align: CENTER
            on_click:
              - script.execute:
                  id: enter_digit
                  digit: ${key_top_left}

        - button:
            align: CENTER
            x: 43
            y: 8
            width: 76
            height: 40
            widgets:
              - label:
                  text: "${key_top_right}"
                  text_font: montserrat_20
                  align: CENTER
            on_click:
              - script.execute:
                  id: enter_digit
                  digit: ${key_top_right}

        - button:
            align: CENTER
            x: -43
            y: 53
            width: 76
            height: 40
            widgets:
              - label:
                  text: "${key_bottom_left}"
                  text_font: montserrat_20
                  align: CENTER
            on_click:
              - script.execute:
                  id: enter_digit
                  digit: ${key_bottom_left}

        - button:
            align: CENTER
            x: 43
            y: 53
            width: 76
            height: 40
            widgets:
              - label:
                  text: "${key_bottom_right}"
                  text_font: montserrat_20
                  align: CENTER
            on_click:
              - script.execute:
                  id: enter_digit
                  digit: ${key_bottom_right}

        - button:
            align: CENTER
            y: 101
            width: 170
            height: 36
            widgets:
              - label:
                  text: "BACK"
                  text_font: montserrat_16
                  align: CENTER
            on_click:
              - lambda: |-
                  id(pin_buffer).clear();
                  id(page) = 1;
              - lvgl.label.update:
                  id: pin_display
                  text: "----"
              - lvgl.page.show: modes_page

    # ── ④ Confirmation ────────────────────────────────────────────────
    - id: confirmation_page
      bg_color: 0x000000
      widgets:
        - label:
            id: confirmation_title
            text: "MODE UPDATED"
            text_color: 0x00BCD4
            text_font: montserrat_22
            align: CENTER

        - label:
            text: "Returning to menu..."
            text_color: 0xFFFFFF
            text_font: montserrat_14
            align: CENTER
            y: 35

    # ── ⑤ Night Mode grace period (red screen) ────────────────────────
    - id: night_page
      bg_color: 0xFF0000
      widgets:
        - label:
            text: "ENTER PIN TO"
            text_color: 0xFFFFFF
            text_font: montserrat_20
            align: CENTER
            y: -55

        - label:
            text: "DISARM NIGHT MODE"
            text_color: 0xFFFFFF
            text_font: montserrat_20
            align: CENTER
            y: -25

        - label:
            text: "5 MINUTE GRACE PERIOD"
            text_color: 0xFFFFFF
            text_font: montserrat_12
            align: CENTER
            y: 12

        - button:
            align: CENTER
            y: 62
            width: 190
            height: 48
            bg_color: 0xFFFFFF
            widgets:
              - label:
                  text: "ENTER PIN"
                  text_color: 0xFF0000
                  text_font: montserrat_16
                  align: CENTER
            on_click:
              - lambda: |-
                  id(selected_mode) = 2;
                  id(pin_buffer).clear();
                  id(page) = 2;
              - lvgl.label.update:
                  id: pin_title
                  text: "DISARM NIGHT MODE"
              - lvgl.label.update:
                  id: pin_display
                  text: "----"
              - lvgl.page.show: pin_page


# ════════════════════════════════════════════════════════════════════════
#  🕒 CLOCK: time is synced from Home Assistant every second
# ════════════════════════════════════════════════════════════════════════
time:
  - platform: homeassistant
    id: ha_time
    on_time:
      - seconds: /1
        then:
          - lvgl.label.update:
              id: clock_lbl
              text: !lambda |-
                auto t = id(ha_time).now();
                char buf[10];
                int hour = t.hour % 12;
                if (hour == 0) {
                  hour = 12;
                }
                snprintf(buf, sizeof(buf), "%d:%02d", hour, t.minute);
                return std::string(buf);

          - lvgl.label.update:
              id: clock_period
              text: !lambda |-
                return id(ha_time).now().hour < 12
                  ? std::string("AM")
                  : std::string("PM");

          - lvgl.arc.update:
              id: seconds_ring
              value: !lambda |-
                return id(ha_time).now().second;


# ════════════════════════════════════════════════════════════════════════
#  🏠 HOME ASSISTANT STATES: the Dial listens to your helpers
# ════════════════════════════════════════════════════════════════════════
binary_sensor:
  # Mode 1 (Away): yellow button when ON
  - platform: homeassistant
    id: away_state
    entity_id: ${away_entity}
    on_state:
      then:
        - if:
            condition:
              lambda: "return id(away_state).state;"
            then:
              - lvgl.button.update:
                  id: away_button
                  bg_color: 0xFFFF00
              - lvgl.label.update:
                  id: away_button_lbl
                  text: "${mode_1_name}: ON"
                  text_color: 0x000000
            else:
              - lvgl.button.update:
                  id: away_button
                  bg_color: 0x303030
              - lvgl.label.update:
                  id: away_button_lbl
                  text: "${mode_1_name}: OFF"
                  text_color: 0xFFFFFF

  # Mode 2 (Maid): yellow button when ON
  - platform: homeassistant
    id: maid_state
    entity_id: ${maid_entity}
    on_state:
      then:
        - if:
            condition:
              lambda: "return id(maid_state).state;"
            then:
              - lvgl.button.update:
                  id: maid_button
                  bg_color: 0xFFFF00
              - lvgl.label.update:
                  id: maid_button_lbl
                  text: "${mode_2_name}: ON"
                  text_color: 0x000000
            else:
              - lvgl.button.update:
                  id: maid_button
                  bg_color: 0x303030
              - lvgl.label.update:
                  id: maid_button_lbl
                  text: "${mode_2_name}: OFF"
                  text_color: 0xFFFFFF

  # Night grace period: red screen + alarm beeps while ON
  - platform: homeassistant
    id: grace_state
    entity_id: ${grace_entity}
    on_state:
      then:
        - if:
            condition:
              lambda: "return id(grace_state).state;"
            then:
              - lambda: |-
                  id(page) = 4;
              - lvgl.page.show: night_page
              - script.execute: grace_buzzer
            else:
              - rtttl.stop:
              - script.stop: grace_buzzer
              - if:
                  condition:
                    lambda: "return id(page) == 4;"
                  then:
                    - lambda: |-
                        id(page) = 0;
                        id(pin_buffer).clear();
                    - lvgl.page.show: clock_page


# ════════════════════════════════════════════════════════════════════════
#  🔢 KEYPAD LOGIC: collect digits, check the PIN, tell Home Assistant
# ════════════════════════════════════════════════════════════════════════
script:
  # Adds one digit, shows it masked (* *), checks the PIN after 4 digits
  - id: enter_digit
    parameters:
      digit: int
    then:
      - if:
          condition:
            lambda: "return id(page) == 2 && id(pin_buffer).length() < 4;"
          then:
            - lambda: |-
                id(pin_buffer) += std::to_string(digit);

            - rtttl.play: "key:d=32,o=6,b=160:c6"

            - lvgl.label.update:
                id: pin_display
                text: !lambda |-
                  std::string masked;
                  for (size_t i = 0; i < id(pin_buffer).length(); i++) {
                    masked += "* ";
                  }
                  if (!masked.empty()) {
                    masked.pop_back();
                  }
                  return masked;

            - if:
                condition:
                  lambda: "return id(pin_buffer).length() == 4;"
                then:
                  - script.execute: verify_pin

  # Correct PIN → toggle the selected helper in Home Assistant
  # Wrong PIN   → error beep and clear
  - id: verify_pin
    then:
      - if:
          condition:
            lambda: 'return id(pin_buffer) == "${keypad_pin}";'
          then:
            - rtttl.stop:
            - rtttl.play: "success:d=4,o=5,b=140:c,e,g,c6"

            # Disarm Night Mode (from the red screen)
            - if:
                condition:
                  lambda: "return id(selected_mode) == 2;"
                then:
                  - homeassistant.action:
                      action: input_boolean.turn_off
                      data:
                        entity_id: ${night_entity}
                  - lvgl.label.update:
                      id: confirmation_title
                      text: "NIGHT MODE OFF!"

            # Toggle mode 1 (Away)
            - if:
                condition:
                  lambda: "return id(selected_mode) == 0;"
                then:
                  - if:
                      condition:
                        lambda: "return id(away_state).state;"
                      then:
                        - homeassistant.action:
                            action: input_boolean.turn_off
                            data:
                              entity_id: ${away_entity}
                        - lvgl.label.update:
                            id: confirmation_title
                            text: "${mode_1_name} OFF!"
                      else:
                        - homeassistant.action:
                            action: input_boolean.turn_on
                            data:
                              entity_id: ${away_entity}
                        - lvgl.label.update:
                            id: confirmation_title
                            text: "${mode_1_name} ON!"

            # Toggle mode 2 (Maid)
            - if:
                condition:
                  lambda: "return id(selected_mode) == 1;"
                then:
                  - if:
                      condition:
                        lambda: "return id(maid_state).state;"
                      then:
                        - homeassistant.action:
                            action: input_boolean.turn_off
                            data:
                              entity_id: ${maid_entity}
                        - lvgl.label.update:
                            id: confirmation_title
                            text: "${mode_2_name} OFF!"
                      else:
                        - homeassistant.action:
                            action: input_boolean.turn_on
                            data:
                              entity_id: ${maid_entity}
                        - lvgl.label.update:
                            id: confirmation_title
                            text: "${mode_2_name} ON!"

            - lambda: |-
                id(pin_buffer).clear();
                id(page) = 3;

            - lvgl.page.show: confirmation_page
            - delay: 2s

            - lambda: |-
                id(page) = 1;

            - lvgl.page.show: modes_page

          else:
            - rtttl.stop:
            - rtttl.play: "error:d=8,o=4,b=100:c6,p,c6"

            - lambda: |-
                id(pin_buffer).clear();

            - lvgl.label.update:
                id: pin_display
                text: "----"

            - delay: 700ms

  # Beeps once a second for as long as the grace helper is ON
  - id: grace_buzzer
    mode: restart
    then:
      - while:
          condition:
            lambda: "return id(grace_state).state;"
          then:
            - rtttl.play: "alarm:d=4,o=5,b=120:c6"
            - delay: 1s


# ════════════════════════════════════════════════════════════════════════
#  🔁 HOUSEKEEPING: state refresh + idle timeout
# ════════════════════════════════════════════════════════════════════════
interval:
  # Every 15 minutes, ask Home Assistant to re-send the helper states
  - interval: 15min
    then:
      - homeassistant.action:
          action: homeassistant.update_entity
          data:
            entity_id: ${away_entity}

      - homeassistant.action:
          action: homeassistant.update_entity
          data:
            entity_id: ${maid_entity}

      - homeassistant.action:
          action: homeassistant.update_entity
          data:
            entity_id: ${night_entity}

      - homeassistant.action:
          action: homeassistant.update_entity
          data:
            entity_id: ${grace_entity}

  # Back to the clock after the idle timeout (never during the red screen)
  - interval: 1s
    then:
      - if:
          condition:
            lambda: |-
              return id(page) != 0 &&
                     id(page) != 4 &&
                     !id(grace_state).state &&
                     (uint32_t)(millis() - id(last_touch_ms)) >= ${idle_timeout_ms};
          then:
            - lambda: |-
                id(page) = 0;
                id(pin_buffer).clear();
            - lvgl.page.show: clock_page
```

<!-- YAML:END -->

---

## 🎛️ Make it yours

| I want to... | Change this in **✏️ YOUR SETTINGS** |
|---|---|
| Use my existing helpers | `away_entity`, `maid_entity`, `night_entity`, `grace_entity` |
| Rename the buttons (e.g. "GUEST MODE") | `mode_1_name`, `mode_2_name` |
| Use different digits on the keypad | `key_top_left`, `key_top_right`, `key_bottom_left`, `key_bottom_right` (then update `keypad_pin` in secrets.yaml) |
| Stay on the menu longer | `idle_timeout_ms` (e.g. `"300000"` = 5 minutes) |
| Change the PIN | `keypad_pin` in **secrets.yaml**, then re-install |

<details>
<summary>🎨 <b>Change the colours</b> (click to expand)</summary>

<br>

Search the YAML for these colour codes and replace them with any hex colour (`0xRRGGBB`):

| Colour | Code | Used for |
|---|---|---|
| ![](https://img.shields.io/badge/-%20%20%20%20-00BCD4?style=flat-square) | `0x00BCD4` | Titles and the seconds ring |
| ![](https://img.shields.io/badge/-%20%20%20%20-FFFF00?style=flat-square) | `0xFFFF00` | A button when its mode is ON |
| ![](https://img.shields.io/badge/-%20%20%20%20-303030?style=flat-square) | `0x303030` | A button when its mode is OFF |
| ![](https://img.shields.io/badge/-%20%20%20%20-FF0000?style=flat-square) | `0xFF0000` | Night Mode alert background |

</details>

<details>
<summary>🔊 <b>Change the sounds</b> (click to expand)</summary>

<br>

The buzzer plays [RTTTL ringtones](https://esphome.io/components/rtttl/). Search for `rtttl.play` in the YAML:

| Sound | Default |
|---|---|
| Key press | `key:d=32,o=6,b=160:c6` |
| Correct PIN | `success:d=4,o=5,b=140:c,e,g,c6` |
| Wrong PIN | `error:d=8,o=4,b=100:c6,p,c6` |
| Night alert (every second) | `alarm:d=4,o=5,b=120:c6` |

</details>

<details>
<summary>💡 <b>Ideas for your automations</b> (click to expand)</summary>

<br>

The Dial only flips helpers. **What happens next is up to you**, in Home Assistant. For example:

| When... | You could... |
|---|---|
| 🏃 **Away Mode** turns ON | Turn off all lights, set the thermostat to eco, arm your cameras |
| 🧹 **Maid Mode** turns ON | Unlock the door for a set time, pause motion notifications |
| 🌙 **Night Mode** is ON **and** a door opens | Turn **Night Alarm Grace Active** ON (the Dial turns red) and start a 5-minute timer |
| ⏰ The 5 minutes run out and Night Mode is still ON | Sound the siren, send a critical notification |
| ✅ **Night Mode** turns OFF | Turn **Night Alarm Grace Active** OFF (the red screen closes) |

> ⚠️ Make sure an automation turns the **grace helper OFF** when Night Mode is disarmed. Otherwise the red screen stays up.

</details>

---

## 🔐 Good to know about security

- 🟢 **This is a convenience keypad, not a certified alarm panel.** It's great for switching modes, but don't rely on it as your only protection.
- 🔑 **Use a PIN you don't use anywhere else.** It is compiled into the Dial's firmware, so anyone who takes the device home and has the tools could read it.
- 🔒 **Keep `api_encryption_key` and `ota_password` set.** They stop other devices on your network from talking to or re-flashing your Dial.
- 📵 **Never post your `secrets.yaml`.** Share the main YAML freely, because it contains no private values.

---

## 🛠️ Troubleshooting

| Problem | Fix |
|---|---|
| PIN is accepted but nothing changes in HA | You missed **step 6**: turn on *"Allow the device to perform Home Assistant actions"* |
| Buttons never turn yellow | Check the `*_entity` lines match your helper entity IDs **exactly** (look in Settings → Entities) |
| Clock shows `12:00` and doesn't move | The Dial isn't connected to Home Assistant yet. Check that it's added under ESPHome integrations |
| `Error: secret 'keypad_pin' not defined` | Add the missing line to `secrets.yaml` (step 3) |
| `Invalid key format` on `api_encryption_key` | Paste the real key ESPHome generated, not the placeholder |
| My PIN never works | Your PIN can **only** use the four digits shown on the keypad (default `1 3 6 9`) |
| Red screen won't go away | An automation needs to turn the **grace helper OFF** when Night Mode is disarmed |
| `homeassistant.action` is unknown | Update ESPHome to **2024.8 or newer** |
| USB install can't find the Dial | Try another USB-C cable (some only charge) and another USB port |

---

## 📁 Files in this folder

```text
m5stack-dial-alarm-keypad/
├── 📄 m5stack-dial-alarm-keypad.yaml   ← the ESPHome config (paste this into ESPHome)
├── 🔒 secrets.example.yaml             ← template for your secrets (no real values)
├── 🏠 home-assistant/
│   └── helpers.yaml                    ← the 4 helpers, if you prefer YAML
└── 🖼️ images/                          ← graphics for this page
```

---

<div align="center">

**Built this?** Tell me what you're using your Dial for in the video comments! 🙌

[![Buy Me a Coffee](https://img.shields.io/badge/☕_Buy_me_a_coffee-support_the_channel-FFDD00?style=for-the-badge&labelColor=313F40)](https://buymeacoffee.com/automateverything)

[⬅️ Back to all projects](../README.md)

</div>
