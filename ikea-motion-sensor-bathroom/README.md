<div align="center">

<img src="images/banner.svg" alt="Bathroom on autopilot: lights and exhaust fan run by one IKEA motion sensor" width="100%">

<br>

![Home Assistant](https://img.shields.io/badge/Home%20Assistant-2024.10%2B-18BCF2?style=for-the-badge&logo=homeassistant&logoColor=white)
![Matter](https://img.shields.io/badge/Matter-over%20Thread-313F40?style=for-the-badge)
![IKEA MYGGSPRAY](https://img.shields.io/badge/IKEA-MYGGSPRAY-F2B35B?style=for-the-badge)
![License](https://img.shields.io/badge/license-MIT-3DDC84?style=for-the-badge)

**▶️ Watch the video:** [IKEA's $7 Motion Sensor Now Runs My Bathroom](https://youtu.be/eDK85JqQb48)

### 📋 Get the YAML

[![Copy the YAML](https://img.shields.io/badge/📋_Copy_the_YAML-below_↓-00BCD4?style=for-the-badge)](#-the-complete-yaml)
[![Open the YAML file](https://img.shields.io/badge/📄_Open_the_file-ikea--motion--sensor--bathroom.yaml-F2B35B?style=for-the-badge)](ikea-motion-sensor-bathroom.yaml)
[![Raw YAML](https://img.shields.io/badge/⬇️_Raw_/_download-plain_text-343434?style=for-the-badge)](https://raw.githubusercontent.com/AutomateEverything1010/automate-everything-ha/main/ikea-motion-sensor-bathroom/ikea-motion-sensor-bathroom.yaml)

[What it does](#-what-it-does) ·
[What you need](#-what-you-need) ·
[Setup](#-setup-in-4-steps) ·
[The YAML](#-the-complete-yaml) ·
[Make it yours](#%EF%B8%8F-make-it-yours) ·
[Troubleshooting](#-troubleshooting)

</div>

---

## ✨ What it does

| | When | What happens |
|:-:|---|---|
| 💡 | **You walk in** | The light turns on |
| 🌀 | **You're still there after 2 minutes** | The exhaust fan starts. A quick hand-wash doesn't trigger it |
| 🚪 | **No motion for 5 minutes** | The light turns off, and the fan stops 10 minutes later |
| 🚿 | **You're in the shower** | The light waits **15 minutes** instead of 5 |

### 🚿 Why the shower needs a fix

MYGGSPRAY is a **PIR** sensor: it sees body heat *moving*. It can't see through a glass shower screen, and it can't see you standing still. To the sensor, you've left, so the lights go off on you.

The fix: if the **water heater or exhaust fan is on**, someone is probably showering, so the light waits longer.

```mermaid
flowchart TD
    A["🚶 Motion"] --> B["💡 Light on"]
    B --> C{"Still moving<br>after 2 min?"}
    C -->|Yes| D["🌀 Fan on"]
    C -->|No| E["Fan stays off"]
    D --> F["No motion for 5 min"]
    E --> F
    F --> G{"Water heater<br>or fan on?"}
    G -->|"Yes: maybe a shower"| H["Wait 10 more min"]
    G -->|No| I["💡 Light off"]
    H --> I
    I --> J["🌀 Fan off 10 min later"]
```

---

## 🛒 What you need

| | Item | Notes |
|:-:|---|---|
| 👁️ | **A motion sensor** | I use the **IKEA MYGGSPRAY** (Matter over Thread). Any motion sensor in Home Assistant works |
| 🧵 | **A Thread border router** | Only for Thread sensors like MYGGSPRAY. I use an **Aqara Hub M100**, so no IKEA hub is needed |
| 💡 | **A smart light or switch** | For the bathroom light |
| 🌀 | **A smart switch for the exhaust fan** | It must be rated for your fan |
| 🔥 | **A smart water heater switch** (optional) | Makes the shower fix more reliable |
| 🏠 | **Home Assistant** | 2024.10 or newer |

> ⚡ **Mains wiring in a bathroom is dangerous.** Have an electrician fit the switches for the light, fan and water heater.

---

## 🚀 Setup in 4 steps

### 1️⃣ Add the sensor to Home Assistant

1. Add MYGGSPRAY to the app of your Thread border router (for me, **Aqara Home**) with the Matter code on the sensor
2. In that app, share it with another Matter platform to get a **pairing code**
3. In Home Assistant: **Settings → Devices & services → Add integration → Matter**, say it's already in use elsewhere, and enter the code

> 💡 Pairing fails? Check that **IPv6** is on: **Settings → System → Network**.

### 2️⃣ Turn on packages (once)

In **`/config/configuration.yaml`**, make sure this is there:

```yaml
homeassistant:
  packages: !include_dir_named packages
```

### 3️⃣ Save the YAML and add your entities

Save **[the complete YAML](#-the-complete-yaml)** as **`/config/packages/ikea-motion-sensor-bathroom.yaml`**, then change the **4 lines marked ✏️**. Find your names in **Settings → Devices & services → Entities**.

| ✏️ | In the YAML now | Change it to your... |
|:-:|---|---|
| 1 | `binary_sensor.your_bathroom_motion` | MYGGSPRAY **Occupancy** entity |
| 2 | `switch.your_bathroom_light` | Bathroom light (`light.` or `switch.`) |
| 3 | `switch.your_bathroom_fan` | Exhaust fan (`switch.` or `fan.`) |
| 4 | `switch.your_water_heater` | Water heater. **Don't have one? Put your fan here again** |

> ⚠️ Keep the `&motion`, `&light`, `&fan` and `&heater` words. They let the other rules reuse your names.

### 4️⃣ Restart and test

1. **Settings → System → ⋮ → Restart Home Assistant**
2. Walk in: the light should turn on
3. Keep moving for 2 minutes: the fan should start
4. Leave: the light goes off after 15 minutes if the fan is on, or 5 if it isn't

---

## 📋 The complete YAML

Hover over it and click the **copy button** in the top-right corner.

<!-- YAML:START (auto-generated from ikea-motion-sensor-bathroom.yaml by scripts/sync-yaml-into-readme.py, don't edit here) -->

```yaml
# ╔══════════════════════════════════════════════════════════════════════╗
# ║   Bathroom on autopilot  ·  IKEA MYGGSPRAY + Home Assistant          ║
# ╚══════════════════════════════════════════════════════════════════════╝
#
#  What it does
#    💡  Walk in: the light turns on
#    🌀  Still there after 2 minutes: the exhaust fan starts
#    🚪  No motion for 5 minutes: light off, fan off 10 minutes later
#    🚿  Shower fix: while the water heater or fan is on, the light waits
#        15 minutes instead of 5 (the sensor can't see you behind glass)
#
#  This is a Home Assistant PACKAGE. Save it as
#      /config/packages/ikea-motion-sensor-bathroom.yaml
#  Change only the ✏️ YOUR SETTINGS block, then restart Home Assistant.
#
#  Step-by-step guide: README.md in this folder.

automation:

  # ══════════════════════════════════════════════════════════════════════
  #  💡 RULE 1: walk in → light on
  # ══════════════════════════════════════════════════════════════════════
  - id: bathroom_light_on_with_motion
    alias: "🚿 Bathroom: light on with motion"
    description: "Turns the bathroom light on as soon as the sensor sees motion."
    mode: single
    max_exceeded: silent

    # ── ✏️ YOUR SETTINGS ─────────────────────────────────────────────────
    #  Change only the part AFTER each &name. All three rules below reuse
    #  these values, so you never have to type them again.
    variables:
      motion_sensor: &motion binary_sensor.your_bathroom_motion   # ✏️ 1 · MYGGSPRAY "Occupancy"
      bathroom_light: &light switch.your_bathroom_light           # ✏️ 2 · a light. or switch.
      exhaust_fan: &fan switch.your_bathroom_fan                  # ✏️ 3 · a switch. or fan.
      water_heater: &heater switch.your_water_heater              # ✏️ 4 · no heater? put your FAN here again

      fan_starts_after: &fan_after "00:02:00"     # in the room this long → fan on
      light_off_after: &off_after "00:05:00"      # no motion this long → light off
      extra_shower_time: &shower_extra "00:10:00" # added while the heater or fan is on
      fan_keeps_running: &fan_extra "00:10:00"    # clears the steam after the light is off

    # ── Nothing to change below ──────────────────────────────────────────
    triggers:
      - trigger: state
        entity_id: *motion
        to: "on"
    actions:
      - action: homeassistant.turn_on
        target:
          entity_id: *light

  # ══════════════════════════════════════════════════════════════════════
  #  🌀 RULE 2: still there after 2 minutes → exhaust fan on
  #     Needs the light on for 2 minutes AND motion at or after that point.
  #     A quick hand-wash leaves the light on for a while, but nobody is
  #     moving any more, so the fan stays off.
  # ══════════════════════════════════════════════════════════════════════
  - id: bathroom_fan_on_long_visit
    alias: "🚿 Bathroom: fan on for longer visits"
    description: "Starts the exhaust fan when someone is still moving after 2 minutes."
    mode: single
    max_exceeded: silent
    triggers:
      - trigger: state
        entity_id: *light
        to: "on"
        for: *fan_after
      - trigger: state
        entity_id: *motion
        to: "on"
    conditions:
      - condition: state
        entity_id: *light
        state: "on"
        for: *fan_after
      - condition: state
        entity_id: *motion
        state: "on"
    actions:
      - action: homeassistant.turn_on
        target:
          entity_id: *fan

  # ══════════════════════════════════════════════════════════════════════
  #  🚪 RULE 3: nobody there → light off, then fan off
  # ══════════════════════════════════════════════════════════════════════
  - id: bathroom_off_when_empty
    alias: "🚿 Bathroom: off when empty"
    description: "Light off after no motion, with extra time for showers. The fan follows later."
    mode: restart
    triggers:
      - trigger: state
        entity_id: *motion
        to: "off"
        for: *off_after
    actions:
      # 🚿 The shower fix: heater or fan on? Give it 10 more minutes.
      - if:
          - condition: or
            conditions:
              - condition: state
                entity_id: *heater
                state: "on"
              - condition: state
                entity_id: *fan
                state: "on"
        then:
          - wait_for_trigger:
              - trigger: state
                entity_id: *motion
                to: "on"
            timeout: *shower_extra
            continue_on_timeout: true

      # Motion during the wait means someone is there: stop here, light stays on.
      # The countdown starts again when the sensor next clears.
      # (Keep this OUTSIDE the "if" above, or it won't stop the whole rule.)
      - condition: state
        entity_id: *motion
        state: "off"

      - action: homeassistant.turn_off
        target:
          entity_id: *light

      # 🌀 Let the fan clear the steam, then stop it if the room is still empty
      - delay: *fan_extra
      - condition: state
        entity_id: *motion
        state: "off"
        for: *off_after
      - action: homeassistant.turn_off
        target:
          entity_id: *fan
```

<!-- YAML:END -->

---

## 🎛️ Make it yours

| Want to... | Change |
|---|---|
| 🌀 Start the fan sooner or later | `fan_starts_after` |
| 💡 Keep the light on longer | `light_off_after` |
| 🚿 Take longer showers | `extra_shower_time` |
| 💨 Clear more steam | `fan_keeps_running` |

---

## 🩺 Troubleshooting

| Problem | Try this |
|---|---|
| The light still goes off in the shower | Raise `extra_shower_time`, or switch the water heater on before you go in |
| The light never turns off | Check that the sensor changes to **Clear** in **Developer tools → States** |
| The fan never starts | You need to be moving at or after the 2-minute mark. Check the ✏️ 3 entity name |
| "unknown alias" error | One of the `&` words was deleted. Copy the settings block again |
| Something stayed on after a Home Assistant restart | A restart cancels the countdown. The next visit sets it right |

Want lights that know you're there even when you stand still? That needs an **mmWave presence sensor** instead of PIR.

---

## 🔗 Links

- ▶️ [Watch the video](https://youtu.be/eDK85JqQb48)
- 📂 [All my projects](../README.md)
- ☕ [Buy me a coffee](https://buymeacoffee.com/automateverything)
