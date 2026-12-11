<div align="center">

<img src="images/banner.svg" alt="Doorbell on the TV: who's at the door, over anything" width="100%">

<br>

![Home Assistant](https://img.shields.io/badge/Home%20Assistant-2024.10%2B-18BCF2?style=for-the-badge&logo=homeassistant&logoColor=white)
![Android TV](https://img.shields.io/badge/Android%20TV-8%2B-3DDC84?style=for-the-badge&logo=android&logoColor=white)
![Corner Player](https://img.shields.io/badge/Corner%20Player-network%20control-F2B35B?style=for-the-badge)
![License](https://img.shields.io/badge/license-MIT-3DDC84?style=for-the-badge)

**▶️ Watch the video:** *link coming soon*

### 📋 Get the YAML

[![Copy the YAML](https://img.shields.io/badge/📋_Copy_the_YAML-below_↓-00BCD4?style=for-the-badge)](#-the-complete-yaml)
[![Open the YAML file](https://img.shields.io/badge/📄_Open_the_file-mi--tv--doorbell--popup.yaml-F2B35B?style=for-the-badge)](mi-tv-doorbell-popup.yaml)
[![Raw YAML](https://img.shields.io/badge/⬇️_Raw_/_download-plain_text-343434?style=for-the-badge)](https://raw.githubusercontent.com/AutomateEverything1010/automate-everything-ha/main/mi-tv-doorbell-popup/mi-tv-doorbell-popup.yaml)

[What it does](#-what-it-does) ·
[What you need](#-what-you-need) ·
[Setup in 6 steps](#-setup-in-6-steps) ·
[The YAML](#-the-complete-yaml) ·
[Other doorbells](#-other-doorbells-change-the-trigger) ·
[Dashboard card](#-dashboard-card-test--close-buttons) ·
[Troubleshooting](#-troubleshooting) ·
[Links](#-links)

</div>

---

## ✨ What it does

When someone rings the doorbell, **the door camera pops up in a corner of the TV**, over whatever you're watching. You see who it is without pausing, getting up or finding your phone.

| | Feature | How it works |
|:-:|---|---|
| 🔔 | **Ring → popup** | Home Assistant sees the ring and tells the TV to show the door camera |
| 📺 | **Over anything** | Netflix, YouTube, live TV, a console on HDMI: the popup floats above all of it |
| 🎮 | **Never steals the remote** | The show underneath keeps playing and the remote keeps working |
| 🏷️ | **Clear banner** | "Front Door · Someone is at the door", the time, and a `LIVE` tag |
| ⏱️ | **Closes by itself** | After 45 seconds (you choose), and the corner goes back to what was in it |
| 🔒 | **Stays at home** | No doorbell cloud, no app, no Home Assistant login on the TV: a token protects every request |

<div align="center">
<img src="images/how-it-works.svg" alt="How it works: doorbell, Home Assistant, rest_command, Corner Player popup, closes itself" width="100%">
</div>

### 🧩 How the pieces fit together

```mermaid
flowchart LR
    subgraph HOME["🏠 Home Assistant (this YAML)"]
        T["🔔 Doorbell trigger"]
        A["⚙️ Automation"]
        C["📷 Door camera"]
        R["📡 rest_command"]
    end

    subgraph TV["📺 Android TV"]
        CP["🟧 Corner Player"]
        APP["🎬 Whatever is playing"]
    end

    T --> A
    C -->|"stream address + short-lived token"| A
    A --> R
    R -->|"POST /doorbell + your TV's token"| CP
    CP -->|"popup in the corner"| APP
```

---

## 🛒 What you need

| | Item | Notes |
|:-:|---|---|
| 📺 | **An Android TV or Google TV** | Android 8 or newer. I use a **Xiaomi Mi TV**, cleaned up first with CleanYourTV (step 1) |
| 🟧 | **[Corner Player](https://github.com/maxhayim/corner-player)** | Free, open source picture-in-picture app by **maxhayim**. It does the popup |
| 🏠 | **Home Assistant** | 2024.10 or newer (uses the new `triggers:` / `actions:` style) |
| 📷 | **A camera in Home Assistant** | Any `camera.` entity. Mine is an **Aqara G100** added as a Generic Camera ([how, in my earlier video](https://youtu.be/fI1S7Td39vo)) |
| 🔔 | **Something that says "the bell rang"** | A Toggle helper, a Ring or Reolink doorbell, a Zigbee button... see [Other doorbells](#-other-doorbells-change-the-trigger) |
| 💻 | **A computer, once** | To install Corner Player on the TV over Wi-Fi (ADB) |

---

## 🚀 Setup in 6 steps

### 1️⃣ (Optional) Clean up the TV first

Mi TVs and many other Android TVs come full of ads. **[CleanYourTV](https://github.com/Gathin23/cleanyourtv)** by **Gathin** removes them without root and without uninstalling anything, and a coding assistant (I used **Claude**) does the work for you.

👉 **[How I cleaned my Mi TV with Claude](clean-your-tv.md)**: exactly what I typed, the questions it asks and what I answered, and how to switch debugging off afterwards.

> 💡 Corner Player works on **any** Android TV home screen. Cleaning the TV is a bonus, not a requirement. On CleanYourTV's launcher, Corner Player even gets its own card.

### 2️⃣ Install Corner Player on the TV

Follow the install steps in **[Corner Player's README](https://github.com/maxhayim/corner-player#readme)**. Its `install.sh` builds the app, installs it over Wi-Fi with ADB and allows the corner window.

> 🍎 **On a Mac, after CleanYourTV:** if `adb` can't reach the TV, set `CLEANYOURTV` to your CleanYourTV folder and Corner Player's installer uses its tools instead (see Corner Player's README). Or simply ask Claude: *"install Corner Player from github.com/maxhayim/corner-player on my TV"*.

> 📌 Now give the TV a **fixed IP address** in your router (DHCP reservation). Home Assistant needs to find it at the same address every time.

### 3️⃣ Turn on Network control and try the test popup

On the TV, open **Corner Player**:

1. Switch **Network control** to **On**
2. Write down the **Address** and the **Token** it shows (you need both in step 4)
3. Under **Doorbell**, choose the corner, size, duration and chime you like
4. Press **Test doorbell popup** to see what it will look like 🎉

### 4️⃣ Add your secrets

Open **`/config/secrets.yaml`** in Home Assistant (File editor or Studio Code Server add-on) and add these lines with **your** TV's values. The template is in [`secrets.example.yaml`](secrets.example.yaml).

```yaml
corner_player_doorbell_url: "http://<your-tv-ip>:8765/doorbell"
corner_player_auth: "Bearer <the token shown in Corner Player>"
```

> ⚠️ `corner_player_auth` is the word **Bearer**, **one space**, then the token. Without "Bearer " every request is refused (401).

### 5️⃣ Add the YAML as a package

1. In **`/config/configuration.yaml`**, make sure this is under `homeassistant:` (add it if it's not there):

   ```yaml
   homeassistant:
     packages: !include_dir_named packages
   ```

2. Create the folder **`/config/packages/`** and save **[the complete YAML](#-the-complete-yaml)** in it as **`mi-tv-doorbell-popup.yaml`**
3. **Settings → System → ⋮ → Restart Home Assistant**

> 💡 Already have `packages:` set up? Just drop the file in. Don't like packages? Paste `rest_command:` into `configuration.yaml`, and add the automation and the script through the UI in **YAML mode**.

### 6️⃣ Point it at your doorbell and camera, then test

Open the file and change the **4 lines marked ✏️**:

| ✏️ | In the YAML now | Change it to your... | Where to find it |
|:-:|---|---|---|
| 1 | `input_boolean.your_doorbell` | Doorbell trigger | Or swap the whole trigger: [Other doorbells](#-other-doorbells-change-the-trigger) |
| 2 | `camera.your_door_camera` | Door camera entity | Settings → Devices & services → **Entities** → search "camera" |
| 3 | `http://YOUR_HA_IP:8123` | Home Assistant's address **as an IP** | Settings → System → Network |
| 4 | `Front Door` | The title on the popup | Anything you like |

Restart (or **Developer tools → YAML → Reload all YAML configuration**), then:

1. **Settings → Automations & scenes → Scripts → "📺 Test the TV doorbell popup" → ▶️ Run.** A test popup appears on the TV
2. **Ring the real doorbell.** The door camera pops up 🔔📺

---

## 📋 The complete YAML

This is the whole file, ready to save as `/config/packages/mi-tv-doorbell-popup.yaml`. Hover over it and click the **copy button** in the top-right corner.

> ✏️ You only need to change the **4 lines marked ✏️**. 🔒 Your TV's address and token go in `secrets.yaml` (step 4 above), never in this file.

<!-- YAML:START (auto-generated from mi-tv-doorbell-popup.yaml by scripts/sync-yaml-into-readme.py, don't edit here) -->

```yaml
# ╔══════════════════════════════════════════════════════════════════════╗
# ║   Doorbell on the TV  ·  Home Assistant + Corner Player (Android TV) ║
# ╚══════════════════════════════════════════════════════════════════════╝
#
#  What it does
#    🔔  Someone rings the doorbell
#    📺  The door camera pops up in a corner of the TV, over whatever is on
#        (Netflix, YouTube, live TV, an HDMI input...), with "Someone is at the door"
#    ⏱️  It closes by itself after 45 seconds and the TV carries on
#
#  This is a Home Assistant PACKAGE: one file holding the rest_command,
#  the automation, and a test and a close script. Save it as
#      /config/packages/mi-tv-doorbell-popup.yaml
#  (see step 5 of the README for the one line that turns packages on).
#
#  To make it yours you only need to:
#    1. Put your TV's address and token in secrets.yaml  (copy secrets.example.yaml)
#    2. Change the 4 lines marked ✏️ in the automation below
#    3. Restart Home Assistant, then run the script "📺 Test the TV doorbell popup"
#
#  Step-by-step guide: README.md in this folder.


# ════════════════════════════════════════════════════════════════════════
#  📡 THE REQUEST: how Home Assistant talks to Corner Player on the TV
#     The TV's address and token come from secrets.yaml, never from this file.
#     Nothing to change here.
# ════════════════════════════════════════════════════════════════════════
rest_command:

  tv_doorbell:
    url: !secret corner_player_doorbell_url       # http://<your-tv-ip>:8765/doorbell
    method: post
    headers:
      Authorization: !secret corner_player_auth   # "Bearer <the token shown in Corner Player>"
    content_type: "application/json"
    timeout: 10
    payload: >-
      {{ {"event": event | default("ring"),
          "device": device | default("Front Door"),
          "camera": camera | default(""),
          "url": url | default(""),
          "seconds": seconds | default(45)} | to_json }}

  # ── 📺 A second TV? Remove the # from these lines ─────────────────────
  #    (and add its two lines to secrets.yaml, see secrets.example.yaml)
  # tv2_doorbell:
  #   url: !secret corner_player2_doorbell_url
  #   method: post
  #   headers:
  #     Authorization: !secret corner_player2_auth
  #   content_type: "application/json"
  #   timeout: 10
  #   payload: >-
  #     {{ {"event": event | default("ring"),
  #         "device": device | default("Front Door"),
  #         "camera": camera | default(""),
  #         "url": url | default(""),
  #         "seconds": seconds | default(45)} | to_json }}


# ════════════════════════════════════════════════════════════════════════
#  ⚙️ THE AUTOMATION: doorbell rings → popup on the TV
# ════════════════════════════════════════════════════════════════════════
automation:

  - id: tv_doorbell_popup
    alias: "📺 Doorbell → popup on the TV"
    description: "Shows the door camera in a corner of the TV when someone rings."
    mode: single
    max_exceeded: silent

    triggers:
      # ✏️ 1 · What "the doorbell rang" means in YOUR home.
      #        Here: a Toggle helper that turns ON when the bell is pressed.
      #        Using a Ring, Reolink or Zigbee button instead? The README has
      #        a ready-made trigger for each.
      - trigger: state
        entity_id: input_boolean.your_doorbell
        from: "off"
        to: "on"

    variables:
      # ── ✏️ YOUR SETTINGS ──────────────────────────────────────────────
      door_camera: camera.your_door_camera     # ✏️ 2 · your door camera's entity
      ha_url: "http://YOUR_HA_IP:8123"         # ✏️ 3 · Home Assistant, as the TV reaches it
                                               #        (use the IP address, not homeassistant.local)
      door_name: "Front Door"                  # ✏️ 4 · the title on the popup
      popup_seconds: 45                        # how long it stays up (10 to 3600)

      # Optional: the name of a camera you ALSO saved inside Corner Player
      # (with its rtsp:// address). Gives the smoothest live video.
      # Leave it "" to stream the camera through Home Assistant instead.
      tv_camera_name: ""

      # ── Nothing to change below ───────────────────────────────────────
      #  Home Assistant's camera stream, with the camera's own short-lived
      #  access token, so the TV needs no Home Assistant login.
      camera_stream: >-
        {% set token = state_attr(door_camera, 'access_token') %}
        {{ ha_url ~ '/api/camera_proxy_stream/' ~ door_camera ~ '?token=' ~ token if token else '' }}

    actions:
      - action: rest_command.tv_doorbell
        continue_on_error: true
        data:
          event: ring
          device: "{{ door_name }}"
          camera: "{{ tv_camera_name }}"
          url: "{{ '' if tv_camera_name else camera_stream }}"
          seconds: "{{ popup_seconds }}"

      # 📺 Second TV: remove the # from these lines too
      # - action: rest_command.tv2_doorbell
      #   continue_on_error: true
      #   data:
      #     event: ring
      #     device: "{{ door_name }}"
      #     camera: "{{ tv_camera_name }}"
      #     url: "{{ '' if tv_camera_name else camera_stream }}"
      #     seconds: "{{ popup_seconds }}"

  # ── 🚪 OPTIONAL: door opens → close the popup (someone answered it) ──
  #    Needs a door sensor. Remove the # from these lines and change ✏️ 5.
  # - id: tv_doorbell_close_on_door_open
  #   alias: "📺 Door opened → close the TV popup"
  #   mode: single
  #   triggers:
  #     - trigger: state
  #       entity_id: binary_sensor.your_front_door   # ✏️ 5 · your door sensor
  #       from: "off"
  #       to: "on"
  #   actions:
  #     - action: script.tv_doorbell_close


# ════════════════════════════════════════════════════════════════════════
#  🧪 TEST + ❌ CLOSE BUTTONS (scripts)
#     Settings → Automations & scenes → Scripts → "📺 Test the TV doorbell popup" → ▶️
#     Put both on a dashboard with dashboard-card.yaml in this folder.
# ════════════════════════════════════════════════════════════════════════
script:

  tv_doorbell_test:
    alias: "📺 Test the TV doorbell popup"
    icon: mdi:doorbell-video
    sequence:
      - action: rest_command.tv_doorbell
        data:
          event: test
          device: "Front Door"
          seconds: 15

  # ❌ CLOSE BUTTON: closes the popup straight away (you've seen who it is)
  tv_doorbell_close:
    alias: "📺 Close the TV doorbell popup"
    icon: mdi:close-box-outline
    sequence:
      - action: rest_command.tv_doorbell
        data:
          event: dismiss
          device: "Front Door"
```

<!-- YAML:END -->

---

## 🔔 Other doorbells: change the trigger

Replace the `triggers:` block in the automation with the one that matches your doorbell. **Check your own entity names** in **Developer tools → States** first.

<details>
<summary><b>🔘 Toggle helper</b> (what's in the YAML: something else turns it ON when the bell rings)</summary>

```yaml
    triggers:
      - trigger: state
        entity_id: input_boolean.your_doorbell
        from: "off"
        to: "on"
```

</details>

<details>
<summary><b>💍 Ring doorbell</b> (official Ring integration: a ring is an <code>event.</code> entity)</summary>

```yaml
    triggers:
      - trigger: state
        entity_id: event.your_front_door_ding
        not_from: ["unavailable"]
        not_to: ["unavailable", "unknown"]
    conditions:
      - condition: template
        value_template: "{{ trigger.to_state.attributes.event_type == 'ding' }}"
```

> Ring only shares live video over WebRTC, which the TV can't play, so the popup shows Ring's **snapshot**, refreshed every second.

</details>

<details>
<summary><b>📹 Reolink / UniFi / other doorbells with a "visitor" sensor</b></summary>

```yaml
    triggers:
      - trigger: state
        entity_id: binary_sensor.your_doorbell_visitor
        from: "off"
        to: "on"
```

</details>

<details>
<summary><b>🟢 Zigbee or Wi-Fi button used as a doorbell</b></summary>

Create the automation in the UI with your button as a **Device trigger** (for example "single press"), then switch to **YAML mode** and copy its `triggers:` block in here.

</details>

---

## 🎛️ Make it yours

| Want to... | Change |
|---|---|
| ⏱️ Keep it up longer or shorter | `popup_seconds: 45` (10 to 3600) |
| 🎞️ Get smoother live video | Add your camera's `rtsp://` address **inside Corner Player** (Cameras), then put that name in `tv_camera_name: "Front door"` |
| 📺 Show it on a second TV | Remove the `#` from the **second TV** lines in the YAML, and add `corner_player2_...` to `secrets.yaml` |
| ↘️ Move it to another corner | On the TV: Corner Player → **Doorbell → Popup corner** |
| 🔔 Play a chime | On the TV: Corner Player → **Doorbell → Chime: On** |
| ❌ Close it early | Run the script **📺 Close the TV doorbell popup**, or put it on a dashboard ([card below](#-dashboard-card-test--close-buttons)) |
| 🚪 Close it when someone opens the door | Remove the `#` from the **OPTIONAL: door opens** automation in the YAML and set your door sensor (✏️ 5) |

---

## 🎛️ Dashboard card: Test & Close buttons

The door camera with a **Test TV popup** and a **Close TV popup** button. Built-in cards only, nothing from HACS.

**Dashboard → ✏️ Edit → + Add card → Manual**, paste **[`dashboard-card.yaml`](dashboard-card.yaml)** and change the camera entity.

```yaml
type: vertical-stack
cards:
  - type: picture-entity
    entity: camera.your_door_camera        # ✏️ your door camera
    name: Front Door
    camera_view: auto
    show_state: false
  - type: grid
    columns: 2
    square: false
    cards:
      - type: button
        name: Test TV popup
        icon: mdi:doorbell-video
        tap_action:
          action: perform-action
          perform_action: script.tv_doorbell_test
      - type: button
        name: Close TV popup
        icon: mdi:close-box-outline
        tap_action:
          action: perform-action
          perform_action: script.tv_doorbell_close
```

---

## 🛠️ Troubleshooting

| Problem | Fix |
|---|---|
| The test script does nothing | Look in **Settings → System → Logs** for `rest_command`. A **401** means the token is wrong or `Bearer ` is missing. A timeout means the TV's IP is wrong, the TV is off, or Network control is off |
| Nothing appears but no error | The TV's **screen is off** (standby). Corner Player never wakes the TV, by design |
| Popup shows **NO VIDEO** | The TV can't reach Home Assistant: use HA's **IP address** in `ha_url`, not `homeassistant.local`. Also check the camera isn't `unavailable` |
| Popup shows only the banner | The camera entity has no picture right now. The ring is still shown, so you never miss one |
| The show underneath stutters | Some TV chips struggle with two videos at once. Use the camera's lower-quality **sub-stream** in Corner Player, or keep the Home Assistant stream (the default), which needs no video decoder |
| It popped up after a Home Assistant restart | Keep `from: "off"` (or `not_from: ["unavailable"]` for Ring) in the trigger |
| Works on one TV only | Each TV has **its own token**. TV 2 needs its own two lines in `secrets.yaml` |

---

## 🔒 Before you call it done

- ✅ **Turn network (ADB) debugging off again** on the TV once Corner Player is installed ([how](clean-your-tv.md#-before-you-call-it-done-switch-debugging-off))
- ✅ **Never forward port 8765** on your router. It's for your home network only; from outside, use a VPN
- ✅ Keep the token in `secrets.yaml`, and **don't post your `secrets.yaml`** when you ask for help

---

## 📁 Files in this folder

```text
mi-tv-doorbell-popup/
├── 📄 mi-tv-doorbell-popup.yaml   ← the package: rest_command + automations + test & close scripts
├── 🔒 secrets.example.yaml        ← template for your secrets.yaml
├── 🎛️ dashboard-card.yaml         ← Test & Close buttons for your dashboard
├── 🧹 clean-your-tv.md            ← how I removed the TV's ads with CleanYourTV + Claude
├── 📘 README.md                   ← this guide
└── 🖼️ images/                     ← banner and diagram
```

---

## 🔗 Links

| | Link | What it is |
|:-:|---|---|
| ▶️ | *Video link coming soon* | The video this project is from |
| 🧹 | **[CleanYourTV](https://github.com/Gathin23/cleanyourtv)** | Removes the ads and bloat, adds the clean launcher |
| 🟧 | **[Corner Player](https://github.com/maxhayim/corner-player)** | The picture-in-picture app that shows the popup |
| 📖 | **[Corner Player's doorbell guide](https://github.com/maxhayim/corner-player/blob/main/docs/doorbell.md)** | Every popup option, the full HTTP API, Ring motion popups |
| 🤖 | **[Claude Code](https://claude.com/claude-code)** | The AI assistant that did the TV cleanup |
| 📷 | **[Aqara G100 in Home Assistant](https://youtu.be/fI1S7Td39vo)** | My earlier video: adding the door camera |
| 🏠 | **[All my Home Assistant projects](../)** | The other configs from my videos |

---

## 🙏 Credits

This project only glues together other people's great work. Go give them a ⭐:

- **[CleanYourTV](https://github.com/Gathin23/cleanyourtv)** by **Gathin**: removes the ads and bloat from Android TVs and adds a clean launcher
- **[Corner Player](https://github.com/maxhayim/corner-player)** by **maxhayim**: picture-in-picture over any app, and the doorbell popup itself

---

## ☕ Support the channel

<div align="center">

<a href="https://buymeacoffee.com/automateverything"><img src="https://cdn.buymeacoffee.com/buttons/v2/default-yellow.png" alt="Buy Me a Coffee" height="60"></a>

</div>
