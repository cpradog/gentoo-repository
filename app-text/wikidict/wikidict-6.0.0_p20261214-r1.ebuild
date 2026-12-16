# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517="hatchling"
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1

# Upstream publishes no releases.
COMMIT="388939d23db38151087cdf53e321bdbad72c63d1"

DESCRIPTION="reader.dict's builder of monolingual dictionaries from Wiktionary dumps"
HOMEPAGE="https://github.com/reader-dict/monolingual https://www.reader-dict.com"
SRC_URI="https://github.com/reader-dict/monolingual/archive/${COMMIT}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/monolingual-${COMMIT}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	dev-python/docopt[${PYTHON_USEDEP}]
	dev-python/indexed-bzip2[${PYTHON_USEDEP}]
	dev-python/jaconv[${PYTHON_USEDEP}]
	dev-python/jinja2[${PYTHON_USEDEP}]
	dev-python/marisa-trie[${PYTHON_USEDEP}]
	dev-python/mediawiki-langcodes[${PYTHON_USEDEP}]
	dev-python/mistune[${PYTHON_USEDEP}]
	dev-python/msgspec[${PYTHON_USEDEP}]
	dev-python/python-idzip[${PYTHON_USEDEP}]
	dev-python/requests[${PYTHON_USEDEP}]
	dev-python/rich[${PYTHON_USEDEP}]
	dev-python/wikitextparser[${PYTHON_USEDEP}]
	dev-python/wikitextprocessor[${PYTHON_USEDEP}]
	dev-python/ziamath[${PYTHON_USEDEP}]
	media-gfx/scour[${PYTHON_USEDEP}]
"

PATCHES=(
	"${FILESDIR}/${P}-dictorg-headword.patch"
)
