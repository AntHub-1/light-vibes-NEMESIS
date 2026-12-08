# Light Vibes (NEMESIS build)

Makes the head unit's ambient lighting follow the music, or the car's power or efficiency. Colour
and brightness react to the beat and to the sound's frequency bands, with no microphone. When the music
stops, or Siri or a phone call comes in, your own colour and brightness come back.

This is a fork of [lemoyneiv/light-vibes](https://github.com/lemoyneiv/light-vibes), repackaged to
install and run as a plain NEMESIS package instead of an HMG-API mod. **HMG-API is not required.**
See [NOTICE.md](NOTICE.md) for what's different and why, and the upstream project's own
[changelog](CHANGELOG.md) history for everything inherited from it.

Supports the Kia EV6, Kia Niro EV (2023), Hyundai Ioniq 5 and Hyundai Ioniq 6 (USA Gen5W head units). Light Vibes detects
the car and uses its own 64 factory ambient colours, which differ between Kia and Hyundai.

## Install

This build does not need HMG-API. Download `light-vibes-nemesis.zip` from a release, put it on a
USB drive with an `NEMESIS.data` pointing at it (`type=install`, `path=packages/light-vibes-nemesis.zip`),
and install it through NEMESIS the normal way. See [NOTICE.md](NOTICE.md) for the exact install layout.

ADB over USB has to be off, or the port can't read the drive.

To remove it, uninstall the package in NEMESIS Manager.

## Using it

Open **Light Vibes** from NEMESIS Manager's **Launch** button — there's no home-screen tile in this
build, since that comes from HMG-API patching the launcher, which this build doesn't touch.
Every change applies right away.

The app follows the head unit's light and dark themes.

- **On/Off** switches the effect off without uninstalling the package.
- **Presets:** Lively (the default), Marigold, Contrast, Bold Flash, Glow, Epic, Power and
  Efficiency. Tap one to use it. If you switch presets with unsaved changes, the app asks whether to
  save them, save them as a new preset, or discard them.
- **Tabs:** every mode has **Color**, **Brightness** and **Tuning** tabs.

### Music modes

- **Spectrum** gives each sound band its own colour: tap a band, then a colour. **+** splits the
  selected band in two (up to 8 bands), and **−** removes it, with its neighbour taking over its range.
- **Beat** steps around the colour wheel on each beat, by the **Color step** you choose.
- **Pulse** pulses the brightness to the beat in one colour. The **Pulse** card shows the colour in
  use. Pick any colour, or **Drive Mode** at the bottom of the picker to use the car's drive-mode
  colours, which change live as you switch Eco, Normal and Sport. Picking Drive Mode turns on the car's
  **Link to Drive Mode** setting, and picking any other colour turns it off, so the colour shows.
  **Set as ambient light color** also makes the picked colour your car's own ambient colour.
- **Brightness:** **Follow the music** sets a range the brightness moves within, either with the
  **Average loudness** or with a **Flash on beat**. **Fixed level** keeps one brightness.
  **Dimmed in Dark** is the car's own setting, on every mode.
- **Tuning:** how quickly colours change, how easily they switch, each band's sensitivity, and how
  beats are detected. The live meter at the top shows each band's level, what a band or beat has to
  reach (the marker lines), and where the brightness sits in its range.

### Driving modes

These ignore the music. Each fades through the factory colours between a low and a high colour, and
the slider's **Now** shows the current reading.

- **Speed.** Not included in this build — it needs HMG-API's vehicle-speed service, which this
  NEMESIS build doesn't have. See [NOTICE.md](NOTICE.md).
- **Power** follows the total power the motors are using, with separate colours for **Regen**,
  **Zero** and **Full Power** across the **Power Range** (-150 to 350 kW).
- **Efficiency** fades between **Low Efficiency** and **High Efficiency** across the **Efficiency
  Range**, in mi/kWh or km/kWh as the head unit is set. **Efficiency Based On** chooses **Current
  Trip**, worked out by Light Vibes since the car was started, or **Car Average**, the same average
  the cluster shows.
- Each has its own brightness, or the car's **Dimmed in Dark**.
- The **Tuning** tab shows a **Current Drive** graph: the reading over the drive so far, in the colour the
  light had, or would have had, at each moment with the colours and range set now. It updates every second
  while the page is open. Light Vibes records power and efficiency while the car is on, whatever mode
  you use.

### Presets

- **+ New preset**, at the end of the list, starts a preset from Lively as it came. **Save** keeps
  your changes in the current preset, and **Save as…** copies them to a new one. Presets can have
  any name.
- **Delete** removes the current preset. For a built-in preset you've changed, the same prompt offers
  **Reset instead**. Deleted built-in presets come back with **Restore built-in presets** at the end
  of the list.

### Your own light settings

When Light Vibes is turned on, it keeps a copy of your ambient light settings: colour, brightness,
Dimmed in Dark and Link to Drive Mode. When it's turned off, uninstalled or updated, or switched off in
the app, those settings come back, whatever Light Vibes changed meanwhile. The one exception is
**Set as ambient light color** in Pulse: that colour becomes the one that comes back. A change you
make in the car's own settings while Light Vibes is on is undone when it's turned off.

If the car is switched off during a song, or the service stops unexpectedly, your colour comes back at
the next start.

## Audio sources

| Source | Status |
|---|---|
| Apple CarPlay | Works |
| Audio the head unit plays itself, such as Sounds of Nature | Works |
| USB and Bluetooth music | Expected to work, not measured |
| Android Auto | Not measured |
| AM/FM radio, SiriusXM | Not supported |

AM/FM and SiriusXM never reach any part of the head unit the mod can read, except the cabin
microphone hearing the speakers, and the mod doesn't use the microphone.

## What's been tested

This fork changes install and launch plumbing only — the daemon's audio and lamp-control code is
unchanged from upstream. See upstream's own testing notes for what's been tried on the car. The
one thing specific to this fork that hasn't been separately verified on-car is the NEMESIS-native
install/launch path itself (`NEMESIS.data`'s `kind=apk` install and `pkg-launch`), beyond the one
install and launch confirmed while building this fork.

## Ideas and requests

This fork doesn't have its own feedback flow. For anything about the underlying daemon or app
(not the NEMESIS packaging), see [upstream's issues](https://github.com/lemoyneiv/light-vibes/issues).

## If something isn't working

Open **Report a problem** at the top of the app, while parked. For about 15 seconds the light changes
colour and brightness while you watch, with each command listed as it's sent, then your own settings
come back. **Test again** runs it once more.

The report shows Light Vibes's version and the head unit's software version; the HMG-API version
field will show blank or unknown, since this build doesn't use HMG-API. With a USB stick plugged in,
the app also saves the full report in a `Light Vibes reports` folder that you can attach. Over ADB
it's at `/data/hmgapi/public/light-vibes/report.txt` (the daemon creates this path itself; it's a
convention kept from upstream, not a sign HMG-API is involved).

## How it works

- **Audio tap.** CarPlay and the head unit's own audio play out on ALSA `card0` device 2 (`I2S_3`),
  at 48 kHz and 44.1 kHz. The I2S controller's mixer switch `Device2 Tx to Rx Internal Loopback Mode`
  copies the outgoing audio into the same link's capture side, `pcmC0D2c`. The service switches it
  on and reads it. What you hear is unchanged, and nothing is recorded or saved.
- **Hands off Siri and calls.** They record from `pcmC0D0c` and switch the playback side to a lower
  rate. The service lets go of `pcmC0D2c` within about 80 ms when the playback side isn't running at
  44.1 or 48 kHz.
- **Lamp control** (`service call com.hkmc.micom.system`, `com.hkmc.micom.ISystemService`):
  `76` requestSMLStatus, `77` setSMLConfiguration(mode, data) with mode 5 for brightness and mode 9 for
  drive-mode-linked colour, and `78` setSMLRGB(byte[2] r, byte[2] g, byte[2] b). The lamp only reliably
  accepts its factory 64-colour custom wheel, which differs between Kia and Hyundai (`VehicleSettings.apk`);
  both `lightvibesd` and the app auto-detect the vehicle palette (`kia` or `hyundai`, overridable via a
  `palette` setting file). Custom colours are ignored while drive-mode colour is on, so the service turns
  it off while it drives the lamp and restores it afterwards. Commands go through a persistent helper
  (`LampHelper`, run with `app_process`) that keeps the service's binder, falling back to `service call`.
- **Analysis.** A 2048-point FFT every 512 samples (10.7 ms at 48 kHz), for beats, bands and loudness.
- **Settings.** The app writes one-value files in its own folder, and `lightvibesd` applies them
  within half a second.

- **Lamp check.** Lamp commands get no answer, so the service asks the lamp what it's showing about 5 seconds
  after it takes over and writes the result to its log, along with how loud each session was and how many commands it sent.

The log is at `/data/hmgapi/logs/light-vibes/lightvibesd.log` (the daemon creates this path itself;
it's just a convention it kept from upstream, not a sign HMG-API is involved).

## Build

See [NOTICE.md](NOTICE.md) for the exact steps used to build this fork (zig, the Android SDK, and
NEMESIS's own `make_nemesis_package.py` — no HMG-API checkout needed).

## License

AGPL-3.0. See [LICENSE](LICENSE).