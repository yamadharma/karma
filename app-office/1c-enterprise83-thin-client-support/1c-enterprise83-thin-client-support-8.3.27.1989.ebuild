    # Copyright 1999-2019 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI="8"

inherit pax-utils

DESCRIPTION="Support libs for Native linux thin client of 1C ERP system"
HOMEPAGE="http://v8.1c.ru/"

SRC_URI="
	mirror://debian/pool/main/w/webkit2gtk/libwebkit2gtk-4.0-37_2.50.6-1~deb12u2_amd64.deb
	mirror://debian/pool/main/w/webkit2gtk/libjavascriptcoregtk-4.0-18_2.50.6-1~deb12u2_amd64.deb
	mirror://debian/pool/main/i/icu/libicu72_72.1-3+deb12u1_amd64.deb
	mirror://debian/pool/main/liba/libavif/libavif15_0.11.1-1+deb12u1_amd64.deb
	mirror://debian/pool/main/d/dav1d/libdav1d6_1.0.0-2+deb12u1_amd64.deb
	mirror://debian/pool/main/libg/libgav1/libgav1-1_0.19.0-3+b1_amd64.deb
	mirror://debian/pool/main/liby/libyuv/libyuv0_0.0.1991.20261209-1_amd64.deb
	mirror://debian/pool/main/s/svt-av1/libsvtav1enc1_1.4.1+dfsg-1_amd64.deb
	mirror://debian/pool/main/a/abseil/libabsl20240722_20240722.0-4_amd64.deb
	mirror://debian/pool/main/r/rust-rav1e/librav1e0_0.5.1-6_amd64.deb
	mirror://debian/pool/main/libt/libtasn1-6/libtasn1-6_4.21.0-2+b1_amd64.deb
"

SLOT=$(ver_cut 1-4)
LICENSE="misc"
KEYWORDS="amd64"
RESTRICT="strip"

IUSE="+nls"

RDEPEND="app-arch/dpkg
	sys-libs/zlib"

DEPEND="${RDEPEND}"

S="${WORKDIR}"

src_unpack() {
	for i in ${A}
	do
	    dpkg-deb -R "${DISTDIR}"/"${i}" ${WORKDIR}
	    rm -rf ${WORKDIR}/DEBIAN
	done
}

src_install() {
	dodir /opt/1cv8/x86_64/${PV}
	mv "${WORKDIR}"/usr/lib/x86_64-linux-gnu/* "${D}"/opt/1cv8/x86_64/${PV}
}

