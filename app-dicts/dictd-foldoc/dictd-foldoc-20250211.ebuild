# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit unpacker

DEB_PN="dict-foldoc"
DEB_PV="${PV}-1"

DESCRIPTION="The Free On-line Dictionary of Computing for dict"
HOMEPAGE="https://foldoc.org"
SRC_URI="mirror://debian/pool/main/d/${DEB_PN}/${DEB_PN}_${DEB_PV}_all.deb"
S="${WORKDIR}"

LICENSE="FDL-1.1+"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="app-text/dictd"

src_install() {
	insinto /usr/share/dict
	doins usr/share/dictd/foldoc.{dict.dz,index}
}
