<div align="center">

<img src="images/banner.svg" alt="Any button as a doorbell: a Tapo H110 hub rings when a wireless button is pressed" width="100%">

<br>

![Home Assistant](https://img.shields.io/badge/Home%20Assistant-package-18BCF2?style=for-the-badge&logo=homeassistant&logoColor=white)
![Tapo H110](https://img.shields.io/badge/Tapo-H110-F2B35B?style=for-the-badge)
![Integration](https://img.shields.io/badge/TP--Link-built--in%20integration-313F40?style=for-the-badge)
![License](https://img.shields.io/badge/license-MIT-3DDC84?style=for-the-badge)

**▶️ Video coming soon** on [Automate Everything](https://www.youtube.com/@automate_everything1010)

### 📋 Get the YAML

[![Copy the YAML](https://img.shields.io/badge/📋_Copy_the_YAML-below_↓-00BCD4?style=for-the-badge)](#-the-complete-yaml)
[![Open the YAML file](https://img.shields.io/badge/📄_Open_the_file-tapo--h110--doorbell--chime.yaml-F2B35B?style=for-the-badge)](tapo-h110-doorbell-chime.yaml)
[![Raw YAML](https://img.shields.io/badge/⬇️_Raw_/_download-plain_text-343434?style=for-the-badge)](https://raw.githubusercontent.com/AutomateEverything1010/automate-everything-ha/main/tapo-h110-doorbell-chime/tapo-h110-doorbell-chime.yaml)

[What it does](#-what-it-does) ·
[What you need](#-what-you-need) ·
[Setup](#-setup-in-5-steps) ·
[The YAML](#-the-complete-yaml) ·
[Make it yours](#%EF%B8%8F-make-it-yours) ·
[Troubleshooting](#-troubleshooting)

</div>

---

## ✨ What it does

The **Tapo H110** is sold as a smart remote, but it also has a speaker with doorbell sounds. This turns it into the chime for **any button** in Home Assistant.

| | When | What happens |
|:-:|---|---|
| 🔔 | **Someone presses the button** | Every hub you list rings for 10 seconds |
| 🌙 | **Quiet mode is on** | The hubs stay silent and your phone gets a message |
| ✋ | **They keep pressing** | It rings once, not over and over |

```mermaid
flowchart LR
    A["👆 Button pressed"] --> B{"🌙 Quiet mode?"}
    B -->|No| C["🔔 Hubs ring"]
    B -->|Yes| D["📱 Phone message"]
```

---

## 🛒 What you need

| | Item | Notes |
|:-:|---|---|
| 🔔 | **A Tapo H110** | One or more. Other hubs with a `siren.` entity can work if they support choosing the sound, volume and duration |
| 👆 | **Any wireless button** | Zigbee, Matter, Bluetooth... if Home Assistant sees the press, it works |
| 📱 | **The Home Assistant app** | For messages in quiet mode |
| 🔌 | **A 5V/2A USB adapter** | The H110 doesn't come with one |

---

## 🚀 Setup in 5 steps

### 1️⃣ Add the hub to Home Assistant

1. Set up the H110 in the **Tapo app** first
2. In Home Assistant: **Settings → Devices & services → Add integration → TP-Link Smart Home**, and sign in with your Tapo account when asked
3. Open the hub's page and check that it has a **siren**

### 2️⃣ Turn on packages (once)

In **`/config/configuration.yaml`**, make sure this is there:

```yaml
homeassistant:
  packages: !include_dir_named packages
```

### 3️⃣ Save the YAML and add your entities

Save **[the complete YAML](#-the-complete-yaml)** as **`/config/packages/tapo-h110-doorbell-chime.yaml`**, then change the **2 settings marked ✏️**.

| ✏️ | In the YAML now | Change it to your... |
|:-:|---|---|
| 1 | `siren.your_tapo_hub` | Hub's siren. Find it in **Settings → Devices & services → Entities** |
| 2 | `notify.mobile_app_your_phone` | Phone. Type `notify.mobile_app` in **Developer tools → Actions** to find it |

> ⚠️ Keep the `&chimes`, `&phone`, `&sound`, `&volume` and `&seconds` words. The rest of the file uses them.

### 4️⃣ Restart and test without a button

1. **Settings → System → ⋮ → Restart Home Assistant**
2. Find the new **Doorbell** entity (`input_button.doorbell`) and press it: the hub should ring
3. Turn on **Doorbell quiet mode** and press it again: your phone should get a message

### 5️⃣ Connect your real button

1. **Settings → Automations → Create automation**
2. **When:** Device → your button → *pressed*
3. **Then do:** action **Input button: Press** → **Doorbell**
4. Save, and press the button

> 💡 Why a separate step? Every button brand works a little differently. This way you pick yours from a list and the YAML stays the same, even if you change the button later.

---

## 📋 The complete YAML

Hover over it and click the **copy button** in the top-right corner.

<!-- YAML:START (auto-generated from tapo-h110-doorbell-chime.yaml by scripts/sync-yaml-into-readme.py, don't edit here) -->

```yaml
# ╔══════════════════════════════════════════════════════════════════════╗
# ║   Any button as a doorbell  ·  Tapo H110 + Home Assistant            ║
# ╚══════════════════════════════════════════════════════════════════════╝
#
#  What it does
#    🔔  Someone presses the button: every hub you list rings
#    🌙  Quiet mode is on: the hubs stay silent, your phone gets a message
#    ✋  Someone keeps pressing: it rings once, not over and over
#
#  This is a Home Assistant PACKAGE. Save it as
#      /config/packages/tapo-h110-doorbell-chime.yaml
#  Change only the ✏️ YOUR SETTINGS block, then restart Home Assistant.
#
#  Step-by-step guide: README.md in this folder.

# ── Two helpers, created for you ──────────────────────────────────────────
input_button:
  doorbell:
    name: Doorbell
    icon: mdi:doorbell

input_boolean:
  doorbell_quiet:
    name: Doorbell quiet mode
    icon: mdi:bell-sleep

automation:
  - id: doorbell_chime
    alias: "🔔 Doorbell: ring the chime"
    description: "Rings the hubs, or messages the phone when quiet mode is on."
    mode: single          # presses during a ring are ignored
    max_exceeded: silent

    # ── ✏️ YOUR SETTINGS ─────────────────────────────────────────────────
    #  Change only the part AFTER each &name.
    variables:
      chimes: &chimes                                    # ✏️ 1 · your hub's siren entity
        - siren.your_tapo_hub
        # - siren.your_second_hub                        #      a second hub? remove the first #
      phone: &phone notify.mobile_app_your_phone         # ✏️ 2 · your phone

      ring_sound: &sound "Doorbell Ring 3"               # any sound from the hub's list
      ring_volume: &volume 1                             # 0.1 = quiet, 1 = loudest
      ring_seconds: &seconds 10                          # how long it rings

    # ── Nothing to change below ──────────────────────────────────────────
    triggers:
      - trigger: state
        entity_id: input_button.doorbell
        not_from: "unavailable"
        not_to:
          - "unavailable"
          - "unknown"
    actions:
      - if:
          - condition: state
            entity_id: input_boolean.doorbell_quiet
            state: "on"
        then:
          # 🌙 Quiet mode: phone only
          - action: *phone
            data:
              title: "🔔 Doorbell"
              message: "Someone is at the door."
        else:
          # 🔔 Ring. The sound is chosen every time, so if you also use the
          #    hub as an alarm, a visitor never gets the alarm sound.
          - action: siren.turn_on
            target:
              entity_id: *chimes
            data:
              tone: *sound
              volume_level: *volume
              duration: *seconds
      # ✋ Ignore repeat presses until the ring is over
      - delay:
          seconds: *seconds
```

<!-- YAML:END -->

---

## 🎛️ Make it yours

| Want to... | Do this |
|---|---|
| 🎵 Change the sound | Edit `ring_sound`. The names are in the **alarm sound** list on the hub's page. Copy one exactly |
| 🔉 Make it quieter | Lower `ring_volume`, for example `0.4` |
| ⏱️ Ring for longer | Raise `ring_seconds` |
| 🏠 Ring in more rooms | Add another hub under `chimes` |
| 🌙 Go quiet at night by itself | Make an automation that turns **Doorbell quiet mode** on and off at set times |

---

## 🩺 Troubleshooting

| Problem | Try this |
|---|---|
| Nothing rings | Check **Developer tools → States**: is the hub's siren `unavailable`? Then it's offline. Also check that quiet mode is off |
| "Invalid tone" error | The sound name must match the hub's list exactly, including capitals |
| No phone message | Check the ✏️ 2 name, and that the app is allowed to send notifications |
| The Doorbell entity works but the real button doesn't | Go back to step 5. Open the button's device page and check that a press shows up there |
| "unknown alias" error | One of the `&` words was deleted. Copy the settings block again |

> 📶 The hub needs your Wi-Fi and Home Assistant to be running, so don't make it your only doorbell if you can't afford to miss a visitor.

---

## 🔗 Links

- 📺 [Show your doorbell camera on the TV](../mi-tv-doorbell-popup/)
- 📂 [All my projects](../README.md)
- ☕ [Buy me a coffee](https://buymeacoffee.com/automateverything)
