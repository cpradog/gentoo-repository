# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517="hatchling"
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 git-r3

DESCRIPTION="Convert reader.dict dictd databases with HTML definitions to plain text"
HOMEPAGE="https://codefloe.com/cpradog/dictd-html2text"
EGIT_REPO_URI="https://codefloe.com/cpradog/${PN}.git"

LICENSE="EUPL-1.2"
SLOT="0"

distutils_enable_tests pytest
