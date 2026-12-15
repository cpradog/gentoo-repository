# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_USE_PEP517="setuptools"
PYPI_PN="indexed_bzip2"
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="Fast parallel random access to bzip2 files"
HOMEPAGE="https://github.com/mxmlnkn/librapidarchive https://pypi.org/project/indexed-bzip2/"

LICENSE="|| ( MIT Apache-2.0 )"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND="dev-python/cython[${PYTHON_USEDEP}]"
