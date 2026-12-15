# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit unpacker

DEB_PN="dict-devil"
DEB_PV="${PV}-13.1"

DESCRIPTION="Ambrose Bierce's The Devil's Dictionary for dict"
HOMEPAGE="https://tracker.debian.org/pkg/dict-devil"
SRC_URI="mirror://debian/pool/main/d/${DEB_PN}/${DEB_PN}_${DEB_PV}_all.deb"
S="${WORKDIR}"

LICENSE="public-domain"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="app-text/dictd"

src_install() {
	insinto /usr/share/dict
	doins usr/share/dictd/devil.{dict.dz,index}
}
