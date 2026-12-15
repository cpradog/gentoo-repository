# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit unpacker

MY_P="wikt-en-en-${PV:0:4}-${PV:4:2}-${PV:6:2}"

DESCRIPTION="English Wiktionary definitions for dict, from dictinfo.com"
HOMEPAGE="https://www.dictinfo.com/"
SRC_URI="https://www.dictinfo.com/dictd/${MY_P}-dictd.7z"
S="${WORKDIR}"

LICENSE="CC-BY-SA-3.0"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="app-text/dictd"
BDEPEND="$(unpacker_src_uri_depends)"

src_install() {
	insinto /usr/share/dict
	newins "${MY_P}.dict.dz" en-wiktionary.dict.dz
	newins "${MY_P}.index" en-wiktionary.index
}
