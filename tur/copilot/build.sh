TERMUX_PKG_HOMEPAGE=https://github.com/github/copilot-cli
TERMUX_PKG_DESCRIPTION="GitHub Copilot CLI brings the power of Copilot coding agent directly to your terminal"
TERMUX_PKG_LICENSE="custom"
TERMUX_PKG_MAINTAINER="@termux-user-repository"
TERMUX_PKG_VERSION="0.0.365"
TERMUX_PKG_AUTO_UPDATE=true
TERMUX_PKG_EXCLUDED_ARCHES="arm, i686"

termux_step_get_source() {
	local _arch
	if [ "$TERMUX_ARCH" = "aarch64" ]; then
		_arch=arm64
	elif [ "$TERMUX_ARCH" = "x86_64" ]; then
		_arch=amd64
	else
		termux_error_exit "Unsupported arch: $TERMUX_ARCH"
	fi

	# SHA256 checksums for v0.0.365
	local __sha256sums="
60eed1a2e9b3bab94fdbd09f37f466acd7dfd18d9b7dc009611ba91e96dddf88 copilot-linux-arm64
3ef422e6f39efa3d0b1af01f0f8dc24a37b28e68a04af38f18f1e9c49b51cd6a copilot-linux-amd64
	"
	local __checksum
	local __file
	while read -r __checksum __file; do
		if [ "$__checksum" == "" ]; then continue; fi
		if [ "$__file" != "copilot-linux-${_arch}" ]; then continue; fi
		break
	done <<< "$__sha256sums"

	mkdir -p "$TERMUX_PKG_SRCDIR"
	termux_download \
		"https://github.com/github/copilot-cli/releases/download/v${TERMUX_PKG_VERSION}/copilot-linux-${_arch}" \
		"$TERMUX_PKG_SRCDIR/copilot" \
		"$__checksum"
}

termux_step_make() {
	:
}

termux_step_make_install() {
	install -Dm700 "$TERMUX_PKG_SRCDIR/copilot" "$TERMUX_PREFIX/bin/copilot"
}
