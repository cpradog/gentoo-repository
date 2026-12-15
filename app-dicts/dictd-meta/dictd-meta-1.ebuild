# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Meta package for the English and Spanish dict dictionaries"
HOMEPAGE="https://www.dict.org"

LICENSE="metapackage"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	app-dicts/dictd-bouvier
	app-dicts/dictd-devil
	app-dicts/dictd-elements
	app-dicts/dictd-en-wiktionary
	app-dicts/dictd-es-wiktionary
	>=app-dicts/dictd-foldoc-20250211
	app-dicts/dictd-gcide
	app-dicts/dictd-jargon
	app-dicts/dictd-moby-thesaurus
	app-dicts/dictd-vera
	app-dicts/dictd-wn
	app-text/dictd
"
