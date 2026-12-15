# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit unpacker

DEB_PN="dict-bouvier"
DEB_PV="${PV}.revised-3.3"

DESCRIPTION="John Bouvier's Law Dictionary, Revised Sixth Edition (1856), for dict"
HOMEPAGE="https://tracker.debian.org/pkg/dict-bouvier"
# Debian dropped the package after buster; its archive keeps the last build.
SRC_URI="https://archive.debian.org/debian/pool/main/d/${DEB_PN}/${DEB_PN}_${DEB_PV}_all.deb"
S="${WORKDIR}"

LICENSE="public-domain"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="app-text/dictd"

src_install() {
	insinto /usr/share/dict
	doins usr/share/dictd/bouvier.{dict.dz,index}
}
