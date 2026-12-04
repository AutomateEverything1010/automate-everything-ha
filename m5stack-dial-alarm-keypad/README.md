<div align="center">

<img src="images/banner.svg" alt="DIY Alarm Keypad built on the M5Stack Dial" width="100%">

<br>

![ESPHome](https://img.shields.io/badge/ESPHome-2024.8%2B-000000?style=for-the-badge&logo=esphome&logoColor=white)
![Home Assistant](https://img.shields.io/badge/Home%20Assistant-ready-18BCF2?style=for-the-badge&logo=homeassistant&logoColor=white)
![M5Stack Dial](https://img.shields.io/badge/M5Stack-Dial%20(ESP32--S3)-FF6A13?style=for-the-badge)
![LVGL](https://img.shields.io/badge/UI-LVGL-343434?style=for-the-badge)
![License](https://img.shields.io/badge/license-MIT-3DDC84?style=for-the-badge)

**▶️ Watch the video:** *link coming soon*

[What it does](#-what-it-does) ·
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
3. Click **Edit** on the new device, **delete everything**, and paste in [`m5stack-dial-alarm-keypad.yaml`](m5stack-dial-alarm-keypad.yaml)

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

[⬅️ Back to all projects](../README.md)

</div>
