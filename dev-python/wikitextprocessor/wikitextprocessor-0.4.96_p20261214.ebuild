# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517="setuptools"
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1

# reader.dict's fork, which wikidict needs; it publishes no releases.
COMMIT="51703f66180e2e1ab8bd2f8cc67cdb30d006bc10"
SCRIBUNTO_COMMIT="d35ca1f8d5fd23f1a9915e497cc00cac238f28c4"

DESCRIPTION="Parser and expander for Wikipedia and Wiktionary dumps, with Lua support"
HOMEPAGE="https://github.com/reader-dict/wikitextprocessor"
SRC_URI="
	https://github.com/reader-dict/wikitextprocessor/archive/${COMMIT}.tar.gz
		-> ${P}.gh.tar.gz
	https://github.com/wikimedia/mediawiki-extensions-Scribunto/archive/${SCRIBUNTO_COMMIT}.tar.gz
		-> mediawiki-extensions-Scribunto-${SCRIBUNTO_COMMIT}.gh.tar.gz
"
S="${WORKDIR}/${PN}-${COMMIT}"

LICENSE="MIT GPL-2+"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/dateparser-1.3.0[${PYTHON_USEDEP}]
	dev-python/lupa[lua_targets_lua5-1,${PYTHON_USEDEP}]
	dev-python/lxml[${PYTHON_USEDEP}]
	dev-python/mediawiki-langcodes[${PYTHON_USEDEP}]
	dev-python/psutil[${PYTHON_USEDEP}]
	dev-python/regex[${PYTHON_USEDEP}]
	dev-python/requests[${PYTHON_USEDEP}]
"

PATCHES=(
	"${FILESDIR}/${P}-interwiki-map-file.patch"
)

src_prepare() {
	local scribunto="src/wikitextprocessor/lua/mediawiki-extensions-Scribunto"
	rmdir "${scribunto}" || die
	mv "${WORKDIR}/mediawiki-extensions-Scribunto-${SCRIBUNTO_COMMIT}" "${scribunto}" || die

	distutils-r1_src_prepare
}
