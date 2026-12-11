<div align="center">

# 🧹 How I cleaned my Mi TV with Claude

**No root · nothing uninstalled · undo with one command · I didn't type a single command myself**

[![CleanYourTV](https://img.shields.io/badge/CleanYourTV-by_Gathin-3DDC84?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Gathin23/cleanyourtv)
[![Claude Code](https://img.shields.io/badge/Claude_Code-did_the_work-D97757?style=for-the-badge)](https://claude.com/claude-code)

[⬅️ Back to the doorbell project](README.md)

</div>

---

> 📌 **This is not my project.** All the clever work is **[CleanYourTV](https://github.com/Gathin23/cleanyourtv)** by **Gathin**, and its README is the real guide. This page only shows **exactly what I typed** and what to expect, so you can follow along with the video.

## ✨ What it does to the TV

| | Before | After |
|:-:|---|---|
| 📢 | "Sponsored" banners and autoplaying promos on the home screen | A calm home screen: clock, date and the apps you actually use |
| 🕵️ | Telemetry and "TV Quality" log uploaders running in the background | Switched off |
| 📦 | Preloaded apps you never asked for | Switched off (**disabled, not uninstalled**) |
| ↩️ | | A **backup** of how it was, and one command to put it all back |

---

## 🛒 What you need

| | Item | Notes |
|:-:|---|---|
| 📺 | **An Android TV or Google TV** | Xiaomi, TCL, Hisense, Sony, OnePlus, Realme and most others. ❌ Not Samsung, LG, Roku or Fire TV |
| 💻 | **A computer on the same Wi-Fi** | I used a Mac. Windows and Linux work too |
| 🤖 | **A coding assistant with a terminal** | I used **[Claude Code](https://claude.com/claude-code)** |
| ⏱️ | **About 15–20 minutes per TV** | Most of the first one is downloading Android tools |

---

## 🚀 What I did, step by step

### 1️⃣ Switch on developer mode on the TV

1. **Settings → Device Preferences → About**
2. Press **OK** on **Build** **7 times** ("You are now a developer")
3. Go back → **Developer options** → turn on **USB debugging** (and **Network debugging** if your TV has it)
4. Note the TV's **IP address**: **Settings → Network & Internet →** your Wi-Fi

### 2️⃣ Give Claude the repo

Open Claude Code in an empty folder and type:

```text
https://github.com/Gathin23/cleanyourtv download this REPO
```

Then:

```text
run it
```

That's really all. Claude reads the repo's own instructions and takes it from there.

### 3️⃣ Answer its questions

Claude **asks before it does anything**. These are the questions I got, and what I answered:

| Claude asks... | I said | Why |
|---|---|---|
| Can I download adb, Java 17 and the Android SDK (~400 MB)? | **Yes, download** | It needs them to talk to the TV and build the launcher. They go in your home folder, no admin password |
| Can I accept Google's Android SDK licence? | **Yes, accept** | It won't accept it for you |
| What's the TV's IP address? | *my TV's IP* | |
| "Allow USB debugging?" on the TV | Tick **Always allow**, press **Allow** | One time only |
| Which features do you still use? | **Screen mirroring** only | Unticked = switched off: I turned off Google Assistant, MX Player and YouTube Music |
| What's plugged into the TV's USB ports? | **Nothing, TV is on Wi-Fi** | Some TVs cut USB power while debugging is on |
| Can I install 3 small Python packages? | **Yes, install** | Only inside the repo's own folder |

> 🍎 **On a Mac**, Claude can't reach the TV directly (macOS's Local Network privacy blocks it). It starts the repo's small **relay** in a Terminal tab for you. Leave that tab open until it's done.

### 4️⃣ Watch it work

On my TV it then:

1. Recognised the exact model and found the notes for it in the repo
2. **Backed up** the TV's apps and settings
3. Switched off **27 apps** in three small batches (telemetry → ads → extras), checking a screenshot of the TV after each one
4. Rebooted the TV and checked nothing turned itself back on
5. Built the clean launcher and set it as the home screen

### 5️⃣ Test with your real remote

Home, Back, the Netflix / Prime Video buttons, volume, and switching the TV off and on.

---

## 🔒 Before you call it done: switch debugging off

Network debugging on port 5555 has **no password**. Anything on your Wi-Fi could connect to the TV while it's on.

> ⚠️ **Install [Corner Player](https://github.com/maxhayim/corner-player) first** if you're doing the doorbell popup too: it needs debugging for its install. **Then** close it.

Just tell Claude:

```text
I'm done, close debugging
```

It walks you through switching **Network debugging** and **USB debugging** off on the TV, revoking the debugging authorisations, rebooting, and then **checks that port 5555 is really closed**.

---

## ↩️ Changed your mind? Undo everything

Everything was only *disabled*, and the list of what changed is saved in the repo's `work/` folder. Switch debugging back on and tell Claude:

```text
restore my TV
```

It runs the repo's `tools/restore.sh`, which switches every app back on and brings the stock home screen back.

> 🔒 The repo keeps your backup, the lists and the screenshots in `backup/`, `work/` and `shots/`. They're git-ignored, so they never get committed. Don't share them: they include your TV's details.

---

<div align="center">

**Next:** [📺 make the doorbell pop up on the TV →](README.md#-setup-in-6-steps)

⭐ If CleanYourTV helped you, **[give Gathin's repo a star](https://github.com/Gathin23/cleanyourtv)**.

</div>
