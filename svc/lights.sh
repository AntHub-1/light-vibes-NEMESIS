#!/system/bin/sh
# Light Vibes: makes the ambient light follow the music, power or efficiency.
# All the work is done by lightvibesd, which this just execs as root. Settings are
# one-value files the app writes in its own data folder; until the app has been
# opened, the shipped defaults (next to this script) apply.
MOD=/data/nemesis/apps/light-vibes
exec "$MOD/bin/lightvibesd" /data/data/lightvibes.app/files/settings "$MOD/defaults"
