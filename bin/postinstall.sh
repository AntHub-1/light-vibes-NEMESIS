#!/system/bin/sh
# NEMESIS runs this after the tree is copied to /data/nemesis/apps/light-vibes,
# cwd already set there. zip doesn't always keep the exec bit, so set it by hand.
chmod 755 bin/lightvibesd svc/lights.sh 2>/dev/null
exit 0
