# Jacked

**Your own music on the in-game phone.** Jacked is a phone app for GTA VI. It lets you browse the
music on your Subsonic server (Navidrome, Gonic and others) and plays what you pick on the car radio's
**Bluetooth** station. It is an add-on for the
[GTA 6 Custom Radio](https://github.com/jurrebuunk/GTA-6-Custom-Radio-Station-fork) mod (the version with Subsonic, a fork of
[kunaiss's mod](https://github.com/kunaiss/GTA-6-Custom-Radio-Station)) and runs on
[phone-kit](https://github.com/dazacode/phone-kit).

| Home | Records | Record | On Air | Not tuned in |
| :---: | :---: | :---: | :---: | :---: |
| ![Home](docs/screenshots/home.png) | ![Records](docs/screenshots/records.png) | ![A record](docs/screenshots/record.png) | ![On Air](docs/screenshots/on-air.png) | ![On Air, radio not on Bluetooth](docs/screenshots/on-air-off.png) |

<sub>The screenshots use made-up sample music.</sub>

- [Features](#features)
- [What you need](#what-you-need)
- [Install](#install)
- [Set up](#set-up)
- [How to use it](#how-to-use-it)
- [How Jacked and the radio work together](#how-jacked-and-the-radio-work-together)
- [Troubleshooting and support](#troubleshooting-and-support)
- [Files](#files)
- [Credits and licences](#credits-and-licences)

## Features

- **Records, Artists and Mixtapes (your playlists)** are listed A to Z. Instead of search, a letter strip
  lets you jump straight to a letter.
- **Spin it** plays a record or mixtape in order. **Mix it up** shuffles it. You can also pick a song to
  start from that song.
- **Roll the Dice** shuffles your whole library.
- **On Air** shows the song that's playing, with its album cover and progress, plus previous, pause and
  next buttons.
- **Jacked in / Jacked off** tells you whether you can hear it. *Jacked in* means you're sitting in a car
  with its radio on the Bluetooth station.
- **Album covers** come from the radio's own cover cache, cut square.
- **Works with any controller.** Xbox-style controllers and PlayStation controllers (DualSense,
  DualShock 4) work, and so does the keyboard.
- **No login of its own.** The radio does the talking to your server. Jacked never sees your username or
  password, and it makes no network requests itself.
- **Optional.** The radio, its Subsonic sources and its wheel logo work the same without Jacked.

## What you need

| | Version |
| :--- | :--- |
| [VISE](https://github.com/letilav0/VISE) | 0.5.2 or later |
| [phone-kit](https://github.com/dazacode/phone-kit) | 0.3.0 or later |
| [GTA 6 Custom Radio, Subsonic version](https://github.com/jurrebuunk/GTA-6-Custom-Radio-Station-fork) | The `feature/subsonic` branch |
| A Subsonic server | Navidrome, Gonic, Airsonic or another server that speaks the Subsonic API |

## Install

1. **Close the game.**
2. **Install phone-kit** by following its own instructions. If you don't use a mod manager, unzip its
   release into your VISE folder (the folder with `vise_core.dll`).
3. **Install Jacked:**
   - **By hand:** copy this repo's `scripts` folder into your VISE folder. The app ends up in
     `scripts\phone_kit\apps\bluetooth\`.
   - **With Keystone:** install this folder as a mod. `mod.json` tells Keystone what it needs.
4. Start the game. **Jacked** appears on the phone's home screen with its pink round icon.

> The app's folder is called `bluetooth` on purpose. The radio only answers the app with that id, so
> don't rename the folder.

## Set up

Jacked has no settings of its own. Everything is set up in the radio mod.

### 1. Connect the radio to your server

Start the game once, so the radio creates its files. Then open `subsonic.ini` in the radio's folder
(`plugins\gta6-custom-radio\`) and fill in:

```ini
server=http://192.168.1.20:4533   ; the address you open in a browser
username=you
password=your-password
covers=1                          ; album covers, for the wheel and for Jacked
```

Restart the game. In the radio's `radio.log`, lines starting with `subsonic:` show what it found. The
radio's README covers the rest of `subsonic.ini`, such as playlists, the song cache and converting
formats.

### 2. Optional: make the station look like Bluetooth

The screenshots show the station renamed to **Bluetooth**, with a Bluetooth logo on the radio wheel. To
get the same look, copy both pictures from [`extras/bluetooth-station`](extras/bluetooth-station) into
`plugins\gta6-custom-radio\` and set these in `radio.ini`:

```ini
station_name=Bluetooth
custom_logo=logo.png
song_cover=0     ; 0 = the wheel shows the Bluetooth logo; 1 = it shows the playing song's album cover
```

`logo.png` (blue) shows while the radio plays the station. `logo-off.png` (grey, crossed out) shows when
the radio is off or on another station. Back up your own `logo.png` first if you have one.

## How to use it

Open the phone and pick **Jacked**.

### Buttons

| Xbox | PlayStation | Keyboard | What it does |
| :--- | :--- | :--- | :--- |
| D-pad up / down | D-pad up / down | ↑ / ↓ | Move (hold to scroll) |
| D-pad left / right | D-pad left / right | ← / → | Jump to the previous or next letter; on a record, pick Spin it or Mix it up; on On Air, pick a button |
| A | Cross | Enter | Open, or play |
| B | Circle | Backspace or Esc | Back. On the home screen it closes Jacked |
| X | Square | X | Go to On Air |
| Y | Triangle | Y | Pause or play |

You can always leave with **B / Circle**. Putting the phone away closes Jacked too.

### Screens

- **Home:** shows the song that's playing (open it for On Air) and four tiles: **Records**, **Artists**,
  **Mixtapes** and **Roll the Dice**. The badge at the top shows *Jacked in* or *Jacked off*.
- **Records / Artists / Mixtapes:** A-to-Z lists. Left and right jump a whole letter at a time. An artist
  opens their records.
- **A record or mixtape:** **Spin it** (in order), **Mix it up** (shuffled), or pick a song.
- **On Air:** the cover, title, artist and progress, with previous, pause and next buttons. Under them:
  - *Jacked in* or *Jacked off*
  - *Paused* when you paused the music
  - *Not played* when the radio couldn't take what you picked
  - *No radio* when the radio mod isn't answering

### Where the music plays

What you pick goes onto the radio's **Phone** source on its own station (Custom, or Bluetooth if you
renamed it). Tune the car radio to that station to hear it. If you start music while you're on foot, it's
waiting there when you get in a car.

## How Jacked and the radio work together

The two mods never load each other. They only exchange messages, so each can be updated or removed on its
own.

```
 Jacked (web page on the phone)
   │  phone.call("bt.albums", 0)                      ▲  the answer
   ▼                                                  │
 phone-kit  ──  "phone_kit.call" event ──▶  GTA 6 Custom Radio
            ◀── "phone_kit.reply" event ──  (reads your Subsonic library,
                                             plays songs, keeps the covers)
```

| | Without Jacked | With Jacked |
| :--- | :--- | :--- |
| Subsonic library, shuffle and playlists on the station | ✔ | ✔ |
| Choose a record, artist or mixtape on the phone | – | ✔ |
| Song info, covers and controls on the phone | – | ✔ |
| Bluetooth logo on the wheel, on or off | ✔ | ✔ |

### What the app asks the radio

The radio answers these calls only from an app with the id `bluetooth`:

| Call | What it does |
| :--- | :--- |
| `bt.hello()` | Counts of songs, records and artists, and the list of mixtapes |
| `bt.albums(offset)` / `bt.artists(offset)` | A page of records or artists, A to Z |
| `bt.artist(name, offset)` | One artist's records |
| `bt.songs(kind, key, offset)` | The songs of a record or mixtape |
| `bt.play(kind, key, track_id, shuffle)` | Plays a record, a mixtape or everything (`kind` `all`) on the Phone source |
| `bt.now()` | The song playing, its position, paused or not, and whether you can hear it (`heard`) |
| `bt.control(what)` | `toggle` (pause or play), `next` or `prev` |
| `bt.cover(track_id)` | The album cover as a picture in parts, or `pending` while it downloads |

The radio's [`src/phone_app.hpp`](https://github.com/jurrebuunk/GTA-6-Custom-Radio-Station-fork/blob/feature/subsonic/src/phone_app.hpp) documents the
exact answers.

### Limits the two mods work around

- **Message size.** VISE allows at most 512 values per message and 4 KB per piece of text. So the radio
  sends long lists in pages and covers in parts of 3.8 KB, which Jacked joins back together.
- **PlayStation controllers.** phone-kit only reads Xbox-style controllers. While Jacked is open, the
  radio reads your DualSense or DualShock 4 itself and passes its presses on. Buttons phone-kit already
  sees (for example through DS4Windows or Steam Input) aren't sent twice.

### Which versions go together

| Jacked | GTA 6 Custom Radio | phone-kit | VISE |
| :--- | :--- | :--- | :--- |
| 1.1.0 | Subsonic and phone build (after 1.7.3) | 0.3.0 | 0.5.2 |

## Troubleshooting and support

| What you see | What to do |
| :--- | :--- |
| Jacked isn't on the phone | Check that phone-kit is installed and that the app is in `scripts\phone_kit\apps\bluetooth\`. `vise.log` should say `[phone-kit] app bluetooth on the home screen`. |
| Only the pink top bar shows | Update to Jacked 1.1.0 or later. Earlier versions don't start on phone-kit 0.3.0. |
| "The radio isn't answering" or *No radio* | Update the radio mod to a build with phone support. `radio.log` should say `phone: the Bluetooth app is talking to the radio`. |
| The lists are empty | The radio has no Subsonic server yet (see [Set up](#set-up)), or it is still loading your library. Look for `subsonic:` in `radio.log`. |
| No covers | Set `covers=1` in `subsonic.ini`. A new cover can take a moment while it downloads. |
| Buttons do nothing | Use a radio build with controller forwarding, or try the keyboard to see whether the app itself responds. |
| *Jacked off* while you're in a car | Tune the car radio to the station (Custom or Bluetooth). |
| You picked music but hear nothing | You're on foot, or the radio is on another station. The music waits on the Phone source. |

**Logs to check.** All three are in the game's folder or under it:

- `vise.log`: lines with `[phone-kit]` show the app opening and closing, and errors.
- `phone_kit_host.log`: the phone's web view.
- `plugins\gta6-custom-radio\radio.log`: lines with `phone:` and `subsonic:`.

**Reporting a problem.** Include:

- your Jacked, radio, phone-kit and VISE versions
- your controller
- what you pressed and what happened
- the log lines from around that moment

Problems between the phone and the radio (lists, covers, playback, controller buttons) are usually on the
radio's side. Report those to
[the fork's issues](https://github.com/jurrebuunk/GTA-6-Custom-Radio-Station-fork/issues). Problems with
the phone itself, such as apps not showing or the phone freezing, belong to
[phone-kit](https://github.com/dazacode/phone-kit/issues).

**Your login stays out of reports.** Neither mod writes your username, password or tokens to a log.
Still, never share your `subsonic.ini`.

## Files

```
mod.json                                  Keystone manifest: needs VISE 0.5.2+ and phone-kit 0.3.0+
scripts/phone_kit/apps/bluetooth/
  app.json                                name (Jacked), icon and start page for phone-kit
  index.html                              the whole app: one page, no other code
  icon.png                                the round home-screen icon
  logo.png                                the logo in the app's header and the fallback cover
extras/bluetooth-station/
  logo.png, logo-off.png                  optional Bluetooth logos for the radio wheel (not installed by default)
docs/screenshots/                         the pictures above
```

## Credits and licences

- **phone-kit** by dazacode (MIT OR Apache-2.0) runs the app. It isn't included here; install it from its
  own releases.
- **GTA 6 Custom Radio** plays the music and answers the app. It isn't included here either.
- The Jacked name, icon and design belong to this project's author.
