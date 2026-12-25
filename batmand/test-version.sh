#!/bin/sh

# shellcheck shell=busybox

case "$PKG_NAME" in
batmand)
	# The binary reports the git hash, which is the last part of the
	# package version (2022.12.31~2f62b17d)
	output="$(batmand -v 2>&1)"
	echo "$output"
	echo "$output" | grep -qF "B.A.T.M.A.N. ${PKG_VERSION##*~}"
	;;

*)
	echo "Untested package: $PKG_NAME" >&2
	exit 1
	;;
esac
