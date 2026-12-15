# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..14} )

inherit multiprocessing python-any-r1

DUMP="eswiktionary-${PV}-pages-articles.xml.bz2"
INTERWIKI_MAP="eswiktionary-interwikimap-${PV}.json"

DESCRIPTION="Spanish Wiktionary (Wikcionario) definitions for dict"
HOMEPAGE="https://es.wiktionary.org https://www.reader-dict.com"
# The dumps leave out the interwiki map, so it comes from the live API, whose
# answer can change after the Manifest was made.
SRC_URI="
	https://dumps.wikimedia.org/eswiktionary/${PV}/${DUMP}
	https://es.wiktionary.org/w/api.php?action=query&meta=siteinfo&siprop=interwikimap&format=json&formatversion=2
		-> ${INTERWIKI_MAP}
"
S="${WORKDIR}"

LICENSE="CC-BY-SA-4.0"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="app-text/dictd"
BDEPEND="
	${PYTHON_DEPS}
	$(python_gen_any_dep '
		app-text/wikidict[${PYTHON_USEDEP}]
		dev-python/wikitextprocessor[${PYTHON_USEDEP}]
	')
	app-arch/unzip
	app-text/dictd
	app-text/dictd-html2text
"

python_check_deps() {
	python_has_version "app-text/wikidict[${PYTHON_USEDEP}]" \
		"dev-python/wikitextprocessor[${PYTHON_USEDEP}]"
}

src_unpack() {
	# wikidict reads the dump from data/<locale>/pages-<date>.xml, and takes the
	# snapshot date from the compressed dump next to it.
	mkdir -p data/es || die
	ln -s "${DISTDIR}/${DUMP}" "data/es/pages-${PV}.xml.bz2" || die
	bzip2 -dc "${DISTDIR}/${DUMP}" > "data/es/pages-${PV}.xml" || die
}

src_compile() {
	export WIKITEXTPROCESSOR_INTERWIKI_MAP="${DISTDIR}/${INTERWIKI_MAP}"
	"${EPYTHON}" -m wikidict es --parse || die
	"${EPYTHON}" -m wikidict es --render --workers="$(makeopts_jobs)" || die
	"${EPYTHON}" -m wikidict es --convert --format=dictorg --with-etym-only || die

	unzip -q data/es/es/output/dictorg-es-es.zip -d reader-dict || die
	dictd-html2text \
		--short "Español (Wikcionario)" \
		--url "https://es.wiktionary.org" \
		reader-dict/reader.dict-es.dict.dz reader-dict/reader.dict-es.index \
		es-wiktionary || die
	dictzip es-wiktionary.dict || die
}

src_install() {
	insinto /usr/share/dict
	doins es-wiktionary.{dict.dz,index}
}
