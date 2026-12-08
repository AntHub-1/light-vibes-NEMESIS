# Light Vibes — NEMESIS-only build

Upstream: https://github.com/lemoyneiv/light-vibes (AGPL-3.0). This is a repackaging
of the same `lightvibesd` + `LightVibes.apk`, installed and run as a plain NEMESIS
package instead of an HMG-API mod. You do not need HMG-API installed on the car.

## Why this works

Reading `src/lightvibesd.c`, almost nothing in the daemon actually talks to HMG-API:

- **Light control** is a direct binder call to `com.hkmc.micom.system`
  (`ISystemService` methods 76/77/78) — the car's own system service.
- **Power, efficiency and odometer** readings come from a direct `service call` to
  `com.hkmc.micom.hev` (`IHEVService`) — also the car's own service, not HMG-API's.
- **The app** is launched with its own APK (`app_process`/`pm`), located by the
  daemon from its own binary path, or installed/launched by NEMESIS itself here.
- Everything under `/data/hmgapi/...` in the source (logs, defaults, settings
  fallback) is just a directory convention the daemon creates itself with `mkdir`;
  nothing requires HMG-API's own binary or service to be present for these.

The **one** real dependency is the **Speed** preset: it reads car speed from
`@hmgapi-vehicle`, an abstract Unix socket that only HMG-API's own vehicle bridge
serves. Nothing else in this project resolves speed any other way (the author's own
comments mark "confirmed on-car" only for light control and the HEV flags).

## What's different in this build

- Left out of `NEMESIS.data`: none of the HMG-API mod machinery
  (`mod.json`'s `hmgapi=` requirement, `/data/hmgapi/mods/...` paths). This is a
  native package: `nemesis install light-vibes.zip`, files land in
  `/data/nemesis/apps/light-vibes/`.
- `svc/lights.sh` execs `bin/lightvibesd` straight from that path instead of
  `/data/hmgapi/mods/light-vibes`.
- `app/LightVibes.apk` is installed by NEMESIS's own `[app.0] kind=apk` (it already
  does the `sys.boot_completed` toggle the signer check needs) and launched by
  `component=lightvibes.app/.MainActivity`, so no custom "open" script is needed.
- **Speed mode is not wired up.** Selecting it in the app does nothing harmful —
  `read_speed()` just gets no reply and the daemon hands the lamp back to the car's
  own ambient colour after ~15s — but the light never actually tracks road speed in
  this build. Lively/Marigold/Contrast/Bold Flash/Glow/Epic (all audio-reactive) and
  Power/Efficiency (HEV-service based) are unaffected and work exactly as upstream.

## If you want Speed mode too

It would need a real source for vehicle speed in place of the HMG-API socket. The
project already shows the method: `com.hkmc.micom.hev` exposes odometer (flag 31)
and other HEV counters by plain `service call com.hkmc.micom.hev <flag>` from an adb
shell — the same car-side services already used here for power/efficiency. Speed is
very likely available the same way (either on that service or `com.hkmc.micom.system`/
another `com.hkmc.*` service) but nobody has published the flag number. Finding it is
ordinary on-car probing with `service call` / `logcat` while the car is moving (in a
safe, legal setting — not while actually driving), not something crackable from the
code alone. Once you have a flag number, swap `read_speed()` for a `hev_status()` call
like `read_power()` already does, rebuild, done.

## Building

Same toolchain as upstream's `build.sh` (zig, the Android SDK's `d8`/`aapt`/
`zipalign`/`apksigner`, a JDK) but skip `tools/sign.py` (that's HMG-API's mod signer)
and `mod/mod.json` entirely. After `build.sh`'s "ARM binaries" and "settings app"
steps produce `build/lightvibesd` and `build/app/LightVibes.apk`, drop them into this
tree and zip it:

```bash
mkdir -p light-vibes-nemesis/bin light-vibes-nemesis/app
cp build/lightvibesd light-vibes-nemesis/bin/
cp build/app/LightVibes.apk light-vibes-nemesis/app/
# NEMESIS.data, svc/lights.sh, bin/postinstall.sh, defaults/ as in this folder
python3 /path/to/hmg_nemesis/"NEMESIS Source"/tools/make_nemesis_package.py \
    light-vibes-nemesis -o light-vibes-nemesis.zip
```

Install on the car the normal NEMESIS way (`NEMESIS.data` with `type=install` on a
USB stick, or `nemesis install light-vibes-nemesis.zip` from a shell).
