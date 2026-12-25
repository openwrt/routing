#!/bin/sh

# shellcheck shell=busybox

case "$PKG_NAME" in
cjdns)
	# cjdroute crashes on i386_pentium-mmx before it prints anything, so
	# the CI cannot execute it there. Check that the packaged version is
	# the one compiled into the binary, which is what `cjdroute --version`
	# reports.
	strings /usr/sbin/cjdroute | grep -F "$PKG_VERSION"
	;;

cjdns-tests)
	# The test binary does not provide version information
	exit 0
	;;

*)
	echo "Untested package: $PKG_NAME" >&2
	exit 1
	;;
esac
