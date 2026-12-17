# Jacked

![Jacked: a remote for your own music on the in-game iFruit phone](docs/images/hero.png)

**A remote for your own radio on the in-game phone.** Jacked is a phone app for GTA VI that controls
[GTA 6 Custom Radio](https://github.com/jurrebuunk/GTA-6-Custom-Radio-Station-fork), whatever it plays:
your Subsonic or Plex server, Local Music, YouTube and SoundCloud lists, radio streams, Spotify, Apple Music
or TIDAL. It follows the source the radio has on. With your Subsonic server on, you browse its records,
artists and mixtapes and play them on the car radio. It runs on [phone-kit](https://github.com/dazacode/phone-kit).

> [!IMPORTANT]
> **Jacked only works with [this fork of GTA 6 Custom Radio](https://github.com/jurrebuunk/GTA-6-Custom-Radio-Station-fork)** (the `feature/subsonic` branch).
> It does **not** work with [kunaiss's original mod](https://github.com/kunaiss/GTA-6-Custom-Radio-Station)
> yet. Jacked needs the radio's remote control, which only the fork has. The changes are being offered to
> kunaiss as pull requests; until they are accepted and released, install the fork. Album covers in Jacked
> stay fork-only either way.

<sub>The pictures use made-up sample music.</sub>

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

![One app, every source: Jacked follows the source the radio plays](docs/images/follows-the-radio.png)

- **Follows the radio.** Jacked shows what fits the source the radio plays:

  | The radio plays | Jacked shows |
  | :--- | :--- |
  | A Subsonic or Plex source | **Records**, **Artists**, **Mixtapes** (the server's other sources, such as playlists) and **Roll the Dice** |
  | Local Music | **Folders** (the folders in your music folder) and **Roll the Dice** |
  | YouTube or SoundCloud lists | **Songs** (all of them, A to Z), **Mixtapes** (each list) and **Roll the Dice** |
  | A radio stream or Spotify, Apple Music or TIDAL | **On Air** and **Stations** |

  When you play a record, the radio switches to its **Queue** source. Jacked keeps showing your server
  while the Queue plays.
- **The header takes the colour of the source:** teal for Subsonic, amber for Plex, indigo for Local Music,
  red for YouTube and SoundCloud, purple for streams, and green, red or black for Spotify, Apple Music and
  TIDAL. Everything else stays Jacked pink.
- **The source bar** at the top shows what the radio plays. Open it to switch the radio to any of its
  sources.

![A to Z, no typing: records, artists and a record](docs/images/browse.png)

- **A to Z lists** with a letter strip instead of search: left and right jump a whole letter.
- **Spin it** plays a record or mixtape in order. **Mix it up** shuffles it. You can also pick a song to
  start from it.
- **Roll the Dice** plays a random song and turns shuffle on.

![On Air: jacked in, or jacked off](docs/images/on-air.png)

- **On Air** shows the song that's playing, with its album cover and progress, plus previous, pause and
  next buttons.
- **Jacked in / Jacked off** tells you whether you can hear it. *Jacked in* means you're sitting in a car
  with its radio on the station.
- **Album covers** for Subsonic songs, cut square. Other sources show the Jacked logo.
- **Fast after the first time.** Long lists load once, then Jacked keeps them and only checks that
  they're unchanged.
- **Works with any controller.** Xbox-style controllers and PlayStation controllers (DualSense,
  DualShock 4) work, and so does the keyboard.
- **No login of its own.** The radio does the talking to your servers. Jacked never sees your username or
  password, and it makes no network requests itself.
- **Optional.** The radio works the same without Jacked.

## What you need

| | Version |
| :--- | :--- |
| [VISE](https://github.com/letilav0/VISE) | 0.5.2 or later |
| [phone-kit](https://github.com/dazacode/phone-kit) | 0.3.0 or later |
| [GTA 6 Custom Radio, this fork](https://github.com/jurrebuunk/GTA-6-Custom-Radio-Station-fork) | 1.9.0 with the remote control (the `feature/subsonic` branch). **The original mod won't work yet**, see the note at the top |
| Music | Any source the radio plays. For records, artists and covers: a Subsonic server (Navidrome, Gonic, Airsonic and others); Plex gives records and artists too |

## Install

1. **Close the game.**
2. **Install phone-kit** by following its own instructions. If you don't use a mod manager, unzip its
   release into your VISE folder (the folder with `vise_core.dll`).
3. **Install Jacked:**
   - **By hand:** copy this repo's `scripts` folder into your VISE folder. The app ends up in
     `scripts\phone_kit\apps\bluetooth\`, and its bridge to the radio in `scripts\jacked_bridge.luau`.
   - **With Keystone:** install this folder as a mod. `mod.json` tells Keystone what it needs.
4. Start the game. **Jacked** appears on the phone's home screen with its pink round icon.

> The app's folder is called `bluetooth` on purpose. The bridge script only passes on calls from the app
> with that id, so don't rename the folder.

## Set up

Jacked has no settings of its own. Its sources are the radio's: set them up in the radio mod (music
folder, `youtube.txt`, `plex.txt`, streams, streaming apps). See the radio's README.

### 1. Optional: connect the radio to your Subsonic server

Start the game once, so the radio creates its files. Then open `subsonic.ini` in the radio's folder
(`plugins\gta6-custom-radio\`) and fill in:

```ini
server=http://192.168.1.20:4533   ; the address you open in a browser
username=you
password=your-password
```

Restart the game. In the radio's `radio.log`, lines starting with `subsonic:` show what it found. The
radio's README covers the rest of `subsonic.ini`, such as playlists, the song cache and converting
formats.

### 2. Optional: make the station look like Bluetooth

Jacked's badge says *Jacked in* with a Bluetooth sign. To match it on the radio wheel, rename the station
**Bluetooth** with a Bluetooth logo: copy both pictures from [`extras/bluetooth-station`](extras/bluetooth-station) into
`plugins\gta6-custom-radio\` and set these in `radio.ini`:

```ini
station_name=Bluetooth
custom_logo=logo.png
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

- **Home:** the source bar (open it for **Stations**, every source on the radio), the song that's playing
  (open it for On Air) and the tiles for that source (see [Features](#features)). The badge at the top
  shows *Jacked in* or *Jacked off*.
- **Stations:** every source on the radio. Pick one to switch the radio to it.
- **Records / Folders / Artists / Songs / Mixtapes:** A-to-Z lists. Left and right jump a whole letter at a
  time. An artist opens their records.
- **A record or mixtape:** **Spin it** (in order), **Mix it up** (shuffled), or pick a song.
- **On Air:** the cover, title, artist and progress, with previous, pause and next buttons. Under them:
  - *Jacked in* or *Jacked off*
  - *Paused* when you paused the music
  - *Not played* when the radio couldn't take what you picked
  - *No radio* when the radio mod isn't answering

### Where the music plays

Everything plays on the radio's own station (Custom, or Bluetooth if you renamed it):

- **A record:** on the radio's **Queue** source, in order or mixed up.
- **A mixtape, a song from Songs or a station:** on that source itself, which then goes on from there.
- **A folder of Local Music:** its song plays on Local Music, which then goes on from there. Local Music
  can't go on the Queue.

Tune the car radio to the station to hear it. If you start music while you're on foot, it's waiting there
when you get in a car.

## How Jacked and the radio work together

The two mods never load each other. They only exchange messages, so each can be updated or removed on its
own. The radio has a general **remote control** that any mod can use; Jacked is one of them.

```
 Jacked (web page on the phone)
   │  phone.call("radio.songs", 0, 0)                          ▲  the answer
   ▼                                                           │
 phone-kit ── phone_kit.call ──▶ jacked_bridge.luau ── custom_radio.call ──▶ GTA 6 Custom Radio
           ◀─ phone_kit.reply ──                   ◀─ custom_radio.reply ──  (plays the music,
           ◀─ "now" event ──────                   ◀─ custom_radio.now ────   knows the songs)
```

`jacked_bridge.luau` only passes messages on: from the app with the id `bluetooth`, and only `radio.*`
calls. It makes no game calls and reads no files.

| | Without Jacked | With Jacked |
| :--- | :--- | :--- |
| All of the radio's sources on the station | ✔ | ✔ |
| Choose a record, artist, folder, mixtape or station on the phone | – | ✔ |
| Song info, covers and controls on the phone | – | ✔ |

### What the app asks the radio

| Call | What it does |
| :--- | :--- |
| `radio.sources()` | Every source: its name, its kind (subsonic, plex, local, link, stream, spotify, ...) and how many songs |
| `radio.songs(source, from)` | A page of a source's songs: id, title, artist, album and length |
| `radio.now()` | The song playing, its source, position, paused or not, and whether you can hear it (`tuned`) |
| `radio.select(source)` | Switches the radio to a source |
| `radio.play(source, id)` | Plays a song of a source; the source goes on from there |
| `radio.queue(name, ids, start)` | Plays these songs in this order on the radio's Queue source |
| `radio.control(what, value)` | `toggle`, `next`, `prev`, `shuffle` and more |
| `radio.cover(id)` | A Subsonic song's album cover as a picture in parts, or `pending` while it downloads (this fork only) |

The radio's [`src/remote_control.hpp`](https://github.com/jurrebuunk/GTA-6-Custom-Radio-Station-fork/blob/feature/subsonic/src/remote_control.hpp)
documents the exact answers. The remote control is meant to go to kunaiss's original mod as a pull request; `radio.cover`
is only in the fork.

### Limits the two mods work around

- **Message size.** VISE allows at most 512 values per message and 4 KB per piece of text. So the radio
  sends long lists in pages and covers in parts of 3.8 KB, which Jacked joins back together.
- **PlayStation controllers.** phone-kit only reads Xbox-style controllers. While a phone-kit app is open,
  the radio reads your DualSense or DualShock 4 itself and passes its presses on. Buttons phone-kit already
  sees (for example through DS4Windows or Steam Input) aren't sent twice.

### Which versions go together

| Jacked | GTA 6 Custom Radio | phone-kit | VISE |
| :--- | :--- | :--- | :--- |
| 2.0.0 | This fork, 1.9.0 with the remote control | 0.3.0 | 0.5.2 |
| 1.1.0 | The old Subsonic and phone build (1.7.3) | 0.3.0 | 0.5.2 |

## Troubleshooting and support

| What you see | What to do |
| :--- | :--- |
| Jacked isn't on the phone | Check that phone-kit is installed and that the app is in `scripts\phone_kit\apps\bluetooth\`. `vise.log` should say `[phone-kit] app bluetooth on the home screen`. |
| Only the pink top bar shows | Update to Jacked 1.1.0 or later. Earlier versions don't start on phone-kit 0.3.0. |
| "The radio isn't answering" or *No radio* | Check that `scripts\jacked_bridge.luau` is there and that the radio is this fork's 1.9.0 build. `radio.log` should say `remote: another mod is steering Custom`. |
| The lists are empty | That source has no songs yet, or the radio is still loading it. For Subsonic, look for `subsonic:` in `radio.log`. |
| No covers | Covers are for Subsonic songs only. A new cover can take a moment while it downloads. |
| Buttons do nothing | Use a radio build with controller forwarding, or try the keyboard to see whether the app itself responds. |
| *Jacked off* while you're in a car | Tune the car radio to the station (Custom or Bluetooth). |
| You picked music but hear nothing | You're on foot, or the radio is on another station. The music waits on the station. |

**Logs to check.** All three are in the game's folder or under it:

- `vise.log`: lines with `[phone-kit]` show the app opening and closing, and errors.
- `phone_kit_host.log`: the phone's web view.
- `plugins\gta6-custom-radio\radio.log`: lines with `remote:` and `subsonic:`.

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
scripts/jacked_bridge.luau                passes the app's calls to the radio and its answers back
scripts/phone_kit/apps/bluetooth/
  app.json                                name (Jacked), icon and start page for phone-kit
  index.html                              the whole app: one page, no other code
  icon.png                                the round home-screen icon
  logo.png                                the logo in the app's header and the fallback cover
extras/bluetooth-station/
  logo.png, logo-off.png                  optional Bluetooth logos for the radio wheel (not installed by default)
docs/images/                              the pictures above
docs/gallery/                             the same pictures at 1920 x 1080, and a 256 x 256 icon, for mod sites
```

## Credits and licences

- **phone-kit** by dazacode (MIT OR Apache-2.0) runs the app. It isn't included here; install it from its
  own releases.
- **GTA 6 Custom Radio** plays the music and answers the app. It isn't included here either.
- **Jacked** itself (the app, the bridge script, the icon, logos and design) is released under the
  [MIT licence](LICENSE).

<sub>portwatch-verify-kx5dquurlmi6</sub>
