# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

RUST_MIN_VER="1.95.0"

inherit cargo git-r3

DESCRIPTION="Native Wayland pinentry for GnuPG using egui"
HOMEPAGE="https://github.com/dsociative/pinentry-egui"
EGIT_REPO_URI="https://github.com/dsociative/pinentry-egui.git"

LICENSE="|| ( Apache-2.0 MIT )"
# Dependent crate licenses
LICENSE+="
	Apache-2.0 Boost-1.0 ISC MIT OFL-1.1 UbuntuFontLicense-1.0
	Unicode-3.0 ZLIB
"
SLOT="0"

# Loaded with dlopen(3)
RDEPEND="
	dev-libs/wayland
	media-libs/libglvnd
	x11-libs/libxkbcommon
"

src_unpack() {
	git-r3_src_unpack
	cargo_live_src_unpack
}

pkg_postinst() {
	elog "To use pinentry-egui, add this line to your gpg-agent.conf:"
	elog "  pinentry-program ${EPREFIX}/usr/bin/pinentry-egui"
	elog "and restart the agent with: gpgconf --kill gpg-agent"
}
