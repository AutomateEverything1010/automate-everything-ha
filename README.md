<div align="center">

<img src="images/repo-banner.svg" alt="Automate Everything: Home Assistant projects from the videos" width="100%">

<br>

![Home Assistant](https://img.shields.io/badge/Home%20Assistant-18BCF2?style=for-the-badge&logo=homeassistant&logoColor=white)
![ESPHome](https://img.shields.io/badge/ESPHome-000000?style=for-the-badge&logo=esphome&logoColor=white)
![Safety check](https://img.shields.io/github/actions/workflow/status/AutomateEverything1010/automate-everything-ha/safety-check.yml?style=for-the-badge&label=%F0%9F%9B%A1%EF%B8%8F%20safety%20check)
![License](https://img.shields.io/badge/license-MIT-3DDC84?style=for-the-badge)

**Every config from my YouTube videos, cleaned up and ready for *your* home.**

</div>

---

## 📺 Projects

| | Project | What it is | Hardware |
|:-:|---|---|---|
| <img src="m5stack-dial-alarm-keypad/images/banner.svg" width="220"> | **[DIY Alarm Keypad](m5stack-dial-alarm-keypad/)**<br><br>📋 [**Get the YAML**](m5stack-dial-alarm-keypad/#-the-complete-yaml) | Toggle Away & Maid mode with a PIN, and disarm a Night Mode alert on a round touchscreen | M5Stack Dial |
| <img src="visual-dashboard/images/banner.svg" width="220"> | **[Visual Dashboard](visual-dashboard/)**<br><br>📋 [**Get the YAML**](visual-dashboard/#-the-complete-yaml) | A picture-based dashboard where every device is a photo that lights up when it's on | Wall tablet + HACS cards |
| <img src="mi-tv-doorbell-popup/images/banner.svg" width="220"> | **[Doorbell on the TV](mi-tv-doorbell-popup/)**<br><br>📋 [**Get the YAML**](mi-tv-doorbell-popup/#-the-complete-yaml) | The door camera pops up in a corner of the TV, over any app, whenever someone rings | Android TV + Corner Player |
| <img src="ikea-motion-sensor-bathroom/images/banner.svg" width="220"> | **[Bathroom on Autopilot](ikea-motion-sensor-bathroom/)**<br><br>📋 [**Get the YAML**](ikea-motion-sensor-bathroom/#-the-complete-yaml) | Lights and exhaust fan run by one $7 motion sensor, with a fix for lights going off mid-shower | IKEA MYGGSPRAY + any Thread border router |
| <img src="tapo-h110-doorbell-chime/images/banner.svg" width="220"> | **[Any Button as a Doorbell](tapo-h110-doorbell-chime/)**<br><br>📋 [**Get the YAML**](tapo-h110-doorbell-chime/#-the-complete-yaml) | A smart remote hub becomes the chime for any wireless button, with a quiet mode that messages your phone | Tapo H110 |

*More projects coming with every new video.* 🎬

---

## 🧭 How to use any project

```mermaid
flowchart LR
    A["📂 Open a project folder"] --> B["📋 Copy the YAML"]
    B --> C["✏️ Edit the YOUR SETTINGS block"]
    C --> D["🔒 Add your secrets"]
    D --> E["⚡ Install"]
    E --> F["🏠 Enjoy!"]
```

1. **Open a project folder.** Each one has its own step-by-step guide with pictures.
2. **Edit only the `✏️ YOUR SETTINGS` block** at the top of the YAML. That's where your entity names, labels and options live.
3. **Put passwords and PINs in your own `secrets.yaml`.** Every project includes a `secrets.example.yaml` that shows exactly what to add.

---

## 🛡️ Safe to copy

Every file here is checked so **no private information ever gets published**:

| ✅ Always included | 🚫 Never included |
|---|---|
| Clear placeholders such as `YOUR_WIFI_NAME` | Real passwords, PINs, API keys or tokens |
| `!secret` references for anything private | IP addresses, MAC addresses, e-mail addresses |
| Generic entity names you can rename | Location, remote-access URLs, personal names |

An automatic [safety scanner](scripts/check-secrets.sh) runs on every change, here on GitHub and before every commit.

> **🔒 Never share your own `secrets.yaml`** when asking for help. Copy the main YAML instead, which is safe by design.

---

## ☕ Support the channel

These configs are free. If one saved you a weekend, you can say thanks here:

<div align="center">

<a href="https://buymeacoffee.com/automateverything"><img src="https://cdn.buymeacoffee.com/buttons/v2/default-yellow.png" alt="Buy Me a Coffee" height="60"></a>

</div>

---

## 💬 Questions & ideas

- 🎥 **Ask in the video comments.** That's the fastest way to reach me.
- 🐞 **Found a bug in a config?** [Open an issue](../../issues) (and please remove anything private first).

---

<div align="center">

Released under the [MIT License](LICENSE): use it, change it, share it. ⭐ **Star the repo** if it helped you!

</div>
