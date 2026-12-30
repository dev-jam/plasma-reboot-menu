# plasma-reboot-menu

Adds *Warm Reboot*, *Cold Reboot* and *Soft Reboot* to the power menu of
Kickoff, the start menu of KDE Plasma. The entries run the command of
[reboot-modes](https://github.com/dev-jam/reboot-modes).

They are in the pop-up menu next to the power buttons (*Leave*, *Power* or
*More*, depending on the settings of Kickoff). With *Power and session* in
those settings, Kickoff has no such menu of its own; it then gets a *More*
menu with only the reboots.

## Plasma versions

| Plasma | |
| --- | --- |
| 6.3, 6.4 | works |
| 6.5 and later | no entries: Kickoff is compiled into a plugin there |

Kickoff has no way to add entries from outside: the list of power actions is
fixed in its code.

## How it works

`plasma-reboot-menu-update` copies the installed Kickoff to
`/var/lib/plasma-reboot-menu/share` and patches one file in the copy
(`kickoff.patch`). A script that Plasma reads at login puts that directory
first in `XDG_DATA_DIRS`, so Plasma finds the copy before the original.

* Nothing in `/usr/share/plasma` changes.
* The copy has the same name, so the settings of Kickoff stay as they are.
* Run the script again after an update of Kickoff; a package can do that
  with a trigger. When the patch no longer fits, the copy is removed and
  Plasma uses its own Kickoff.
* A Kickoff in `~/.local/share/plasma/plasmoids` still comes first.

A change shows after logging out and in.

## Requirements

* Plasma 6.3 or 6.4, patch, and reboot-modes.

## Install

```sh
make install                                  # /usr/local, /etc
/usr/local/libexec/plasma-reboot-menu-update  # make the copy
make install PREFIX=/usr DESTDIR=/tmp/stage   # staged, for packaging
```

`make check` runs the tests; `make check KICKOFF=DIR` also tests with a real
Kickoff package, for example
`/usr/share/plasma/plasmoids/org.kde.plasma.kickoff`.

## Packages

* Debian: `devjam-plasma-reboot-menu` in the apt repository
  <https://dev-jam.github.io/debian/>. Its packaging lives in
  <https://github.com/dev-jam/debian-devjam-sources/tree/main/devjam-plasma-reboot-menu>.

## License

GPL-3.0-or-later, see [LICENSE](LICENSE). `kickoff.patch` changes and
quotes a file of KDE's plasma-desktop and is GPL-2.0-or-later, like that
file (Copyright 2020 Mikel Johnson, 2021 Kai Uwe Broulik).
