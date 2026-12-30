# Copyright (C) 2026 Bob Rosbag <mail@bobrosbag.nl>
# SPDX-License-Identifier: GPL-3.0-or-later
#
# plasma-reboot-menu - install targets
#
#   make install     install the update script, the patches and the
#                    environment script of Plasma
#   make uninstall   remove them (first run the update script with --remove)
#   make check       syntax checks and the tests in tests/
#
# Variables: PREFIX (default /usr/local), LIBEXECDIR, DATADIR, SYSCONFDIR
# (default /etc), STATEDIR, DESTDIR (staged installs for packaging).

PREFIX     ?= /usr/local
LIBEXECDIR ?= $(PREFIX)/libexec
DATADIR    ?= $(PREFIX)/share/plasma-reboot-menu
SYSCONFDIR ?= /etc
ENVDIR     ?= $(SYSCONFDIR)/xdg/plasma-workspace/env
STATEDIR   ?= /var/lib/plasma-reboot-menu

INSTALL ?= install
SUBST    = sed -e 's|@STATEDIR@|$(STATEDIR)|g' -e 's|@DATADIR@|$(DATADIR)|g'

.PHONY: all install uninstall check

all:
	@:

install:
	$(INSTALL) -d $(DESTDIR)$(LIBEXECDIR) $(DESTDIR)$(DATADIR)/patches $(DESTDIR)$(ENVDIR)
	$(SUBST) plasma-reboot-menu-update.in > $(DESTDIR)$(LIBEXECDIR)/plasma-reboot-menu-update
	chmod 0755 $(DESTDIR)$(LIBEXECDIR)/plasma-reboot-menu-update
	$(SUBST) plasma-reboot-menu.sh.in > $(DESTDIR)$(ENVDIR)/plasma-reboot-menu.sh
	chmod 0644 $(DESTDIR)$(ENVDIR)/plasma-reboot-menu.sh
	$(INSTALL) -m 0644 patches/*.patch $(DESTDIR)$(DATADIR)/patches/

uninstall:
	rm -f $(DESTDIR)$(LIBEXECDIR)/plasma-reboot-menu-update \
		$(DESTDIR)$(ENVDIR)/plasma-reboot-menu.sh \
		$(addprefix $(DESTDIR)$(DATADIR)/,$(wildcard patches/*.patch))

check:
	sh -n plasma-reboot-menu-update.in
	sh -n plasma-reboot-menu.sh.in
	PLASMOIDS="$(PLASMOIDS)" sh tests/run-tests
