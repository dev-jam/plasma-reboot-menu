# plasma-reboot-menu

Adds *Warm Reboot*, *Cold Reboot* and *Soft Reboot* to the power menus and
the logout screen of KDE Plasma. They run the command of
[reboot-modes](https://github.com/dev-jam/reboot-modes).

| Part of Plasma | Where |
| --- | --- |
| Application Menu (`kicker`) | *Power / Session* |
| Application Launcher (`kickoff`) | the pop-up menu next to the power buttons (*Leave*, *Power* or *More*) |
| Lock/Logout (`lock_logout`) | three extra buttons, off until you check them in *Configure Lock/Logout* |
| Logout screen | a second row of buttons, when it shows all options (*Show Logout Screen*) |

With *Power and session* in its settings, the Application Launcher has no
pop-up menu of its own; it then gets a *More* menu with only the reboots.

The logout screen is the one of the Breeze global theme, which most other
themes also use. A theme with a logout screen of its own keeps that. The
screens that ask to confirm a restart, shutdown or logout do not change, and
neither does the full-screen Application Dashboard.

The login screen (SDDM) gets no entries, on purpose: there anyone can press
the buttons. Its *Restart* follows the default of `reboot-mode`, so with a
cold default a stranger can only reboot cold.

## Plasma versions

| Plasma | |
| --- | --- |
| 6.3, 6.4 | works (tried in 6.3; the patches also fit 6.4) |
| 6.5 and later | no entries: these widgets are compiled into plugins there |

The widgets have no way to add entries from outside: their lists of actions
are fixed in the code. The logout screen is a QML file of the global theme.

## How it works

`plasma-reboot-menu-update` copies the installed widgets and the Breeze
global theme to `/var/lib/plasma-reboot-menu/share` and applies the patches
in `patches/` to the copies. A script that Plasma reads at login puts that
directory first in `XDG_DATA_DIRS`, so Plasma finds the copies before the
originals.

* Nothing in `/usr/share/plasma` changes.
* The copies have the same names, so the settings of the widgets stay as
  they are.
* Run the script again after an update of Plasma; a package can do that
  with a trigger. What its patch no longer fits gets no copy, and
  Plasma uses its own.
* A widget in `~/.local/share/plasma/plasmoids` still comes first.

A change shows after logging out and in.

## Requirements

* Plasma 6.3 or 6.4, patch, and reboot-modes.

## Install

```sh
make install                                  # /usr/local, /etc
/usr/local/libexec/plasma-reboot-menu-update  # make the copies
make install PREFIX=/usr DESTDIR=/tmp/stage   # staged, for packaging
```

`make check` runs the tests; `make check
PLASMA=/usr/share/plasma` also tests with the installed files.

## Packages

* Debian: `devjam-plasma-reboot-menu` in the apt repository
  <https://dev-jam.github.io/debian/>. Its packaging lives in
  <https://github.com/dev-jam/debian-devjam-sources/tree/main/devjam-plasma-reboot-menu>.

## License

GPL-3.0-or-later, see [LICENSE](LICENSE). The files in `patches/` change
and quote files of KDE and have the licenses of those files:
`kickoff.patch`, `kicker.patch` and `logout.patch` GPL-2.0-or-later,
`lock_logout.patch` GPL-2.0-or-later and LGPL-2.0-or-later (`main.qml`).
