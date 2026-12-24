#!/bin/sh

# shellcheck shell=busybox

case "$PKG_NAME" in
vis)
	# The binary reports the git hash, which is the last part of the
	# package version (2013.04.07~7710cce4)
	output="$(vis -v 2>&1)"
	echo "$output"
	echo "$output" | grep -F "visualisation server ${PKG_VERSION##*~}"
	;;

*)
	echo "Untested package: $PKG_NAME" >&2
	exit 1
	;;
esac
