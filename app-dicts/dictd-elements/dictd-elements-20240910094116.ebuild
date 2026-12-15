# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit unpacker

DEB_PN="dict-elements"
DEB_PV="${PV}-1"

DESCRIPTION="Jay Kominek's database of the chemical elements for dict"
HOMEPAGE="https://git.alteholz.dev/alteholz/dict-elements"
SRC_URI="mirror://debian/pool/main/d/${DEB_PN}/${DEB_PN}_${DEB_PV}_all.deb"
S="${WORKDIR}"

LICENSE="public-domain"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="app-text/dictd"

src_install() {
	insinto /usr/share/dict
	doins usr/share/dictd/elements.{dict.dz,index}
}
