# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit unpacker

DEB_PN="dict-jargon"
DEB_PV="${PV}-5"

DESCRIPTION="The Jargon File, a lexicon of hacker slang, for dict"
HOMEPAGE="http://catb.org/jargon/"
SRC_URI="mirror://debian/pool/main/d/${DEB_PN}/${DEB_PN}_${DEB_PV}_all.deb"
S="${WORKDIR}"

LICENSE="public-domain"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="app-text/dictd"

src_install() {
	insinto /usr/share/dict
	doins usr/share/dictd/jargon.{dict.dz,index}
}
