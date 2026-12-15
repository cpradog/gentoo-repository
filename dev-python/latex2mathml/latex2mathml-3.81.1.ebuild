# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517="uv-build"
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="Pure Python library for LaTeX to MathML conversion"
HOMEPAGE="https://github.com/roniemartinez/latex2mathml https://pypi.org/project/latex2mathml/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
