#!/bin/sh
# Makes the vØrk Calendar package for Haiku (an hpkg) from the app folder
# build.sh made: the app with its library in apps/vork_calendar, and an
# entry in the Deskbar's Applications menu. vØrk storage itself (vorkd, the
# daemon) comes from the vØrk storage package.
#
#     haiku/build.sh && haiku/package.sh
#     pkgman install haiku/build/vork_calendar-<version>-x86_64.hpkg
set -e
HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/.." && pwd)
APP=$HERE/build/Calendar
STAGE=$HERE/build/package
# The revision: the commit count (vØrk storage's docs/storage/versioning.md),
# given as REVISION where the sources are copied without .git.
REVISION=${REVISION:-$(git -C "$ROOT" rev-list --count HEAD 2>/dev/null)}
VERSION=$(sed -n 's/^version = "\(.*\)"/\1/p' "$ROOT/Cargo.toml" | head -1 | tr -d '\r')-${REVISION:?no REVISION (the commit count)}
ARCH=x86_64

for f in Calendar lib/libvork_calendar.so; do
	[ -f "$APP/$f" ] || { echo "missing $APP/$f: build it first" >&2; exit 1; }
done

rm -rf "${STAGE:?}"
mkdir -p "$STAGE/apps" "$STAGE/data/deskbar/menu/Applications"
cp -a "$APP" "$STAGE/apps/vork_calendar"
ln -s ../../../../apps/vork_calendar/Calendar \
	"$STAGE/data/deskbar/menu/Applications/vØrk Calendar"

cat > "$STAGE/.PackageInfo" <<EOF
name			vork_calendar
version			$VERSION
architecture	$ARCH
summary			"Calendars on vØrk storage"
description		"Calendars on vØrk storage: each library holding events is a calendar (your own, \
a family's, work's). Events with times, places, notes and repeats, attendees \
from your contacts and their birthdays, and sharing a calendar (a member, a \
reader, free/busy) or one event. A working prototype."
packager		"vØrk <https://github.com/vooteleaer/vork>"
vendor			"vØrk"
licenses {
	"MIT"
}
copyrights {
	"2026 vØrk contributors"
}
provides {
	vork_calendar = $VERSION
	app:vork_calendar = $VERSION
}
requires {
	haiku
	vork_storage
	lib:libgcc_s
	lib:libstdc++
}
urls {
	"https://github.com/vooteleaer/vork-calendar"
}
EOF

PKG=$HERE/build/vork_calendar-$VERSION-$ARCH.hpkg
rm -f "$PKG"
package create -C "$STAGE" "$PKG"
echo "== $PKG"
package list "$PKG" | tail -12
