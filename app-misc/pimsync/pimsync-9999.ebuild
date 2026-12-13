# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

RUST_MIN_VER="1.88.0"

inherit cargo git-r3 shell-completion

DESCRIPTION="Synchronise calendars and contacts"
HOMEPAGE="https://pimsync.whynothugo.nl"
EGIT_REPO_URI="https://git.sr.ht/~whynothugo/pimsync"

LICENSE="EUPL-1.2"
SLOT="0"

DEPEND="dev-db/sqlite:3"
RDEPEND="${DEPEND}"
BDEPEND+=" virtual/pkgconfig"

DOCS=( README.md docs/source/changelog.rst )

src_unpack() {
	git-r3_src_unpack

	pushd "${S}" >/dev/null || die
	cargo_live_src_unpack
	popd >/dev/null || die
}

src_configure() {
	cargo_src_configure --frozen
}

src_install() {
	cargo_src_install
	einstalldocs

	doman pimsync.1 pimsync.conf.5 pimsync-migration.7 pimsync-status.7
	dozshcomp contrib/_pimsync

	exeinto /etc/user/init.d
	newexe contrib/pimsync.openrc pimsync
}
