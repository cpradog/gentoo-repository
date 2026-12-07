# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES=""
# Cargo.toml sets edition 2024.
RUST_MIN_VER="1.85.0"

inherit cargo git-r3 udev

DESCRIPTION="Command-line tool for programming CH57x macro keyboards"
HOMEPAGE="https://github.com/kriomant/ch57x-keyboard-tool"
EGIT_REPO_URI="https://github.com/kriomant/ch57x-keyboard-tool.git"

LICENSE="|| ( Apache-2.0 MIT )"
SLOT="0"
KEYWORDS=""
PROPERTIES="live"

# libusb1-sys builds its bundled libusb when pkg-config cannot find a system one.
DEPEND="dev-libs/libusb:1"
RDEPEND="
	acct-group/plugdev
	${DEPEND}
"
BDEPEND="virtual/pkgconfig"

src_unpack() {
	git-r3_src_unpack

	pushd "${S}" >/dev/null || die
	cargo_live_src_unpack
	popd >/dev/null || die
}

src_install() {
	cargo_src_install

	dodoc README.md example-mapping.yaml doc/actions.md

	udev_dorules "${FILESDIR}"/70-ch57x-keyboard-tool.rules
}

pkg_postinst() {
	udev_reload

	elog "To program the keyboard as a user, you must be in the plugdev group."
}

pkg_postrm() {
	udev_reload
}
