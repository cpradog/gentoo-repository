# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_USE_PEP517="setuptools"
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="Static memory-efficient trie-like structures for Python, based on marisa-trie"
HOMEPAGE="https://github.com/pytries/marisa-trie https://pypi.org/project/marisa-trie/"

LICENSE="MIT || ( BSD-2 LGPL-2.1+ )"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND="dev-python/cython[${PYTHON_USEDEP}]"
