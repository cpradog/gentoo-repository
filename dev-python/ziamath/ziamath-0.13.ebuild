# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517="setuptools"
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="Render MathML and LaTeX math to SVG without LaTeX"
HOMEPAGE="https://ziamath.readthedocs.io https://pypi.org/project/ziamath/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	dev-python/latex2mathml[${PYTHON_USEDEP}]
	>=dev-python/ziafont-0.10[${PYTHON_USEDEP}]
"
