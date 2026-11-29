# Copyright 2021-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="OBS plugin for background removal / virtual green-screen and low-light enhancement"
HOMEPAGE="https://github.com/royshil/obs-backgroundremoval"
SRC_URI="https://github.com/royshil/${PN}/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="GPL-3.0-or-later"
SLOT="0"
KEYWORDS="~amd64"
IUSE="cuda rocm"

RDEPEND="
	>=media-video/obs-studio-28
	media-libs/opencv
	net-misc/curl
	dev-qt/qtbase:6[widgets]
	|| ( sci-libs/onnxruntime-bin sci-libs/onnxruntime )
"
DEPEND="${RDEPEND}"

src_configure() {
	local mycmakeargs=(
		-DCMAKE_BUILD_TYPE=Release
		-DENABLE_FRONTEND_API=ON
		-DENABLE_QT=ON
	)
	cmake_src_configure
}

pkg_postinst() {
	elog "Плагин появится в OBS Studio как фильтр источников."
	elog "Названия фильтров: 'Background removal' и 'Low light enhancement'."
	if use cuda; then
		elog "CUDA: убедитесь, что sci-libs/onnxruntime собран с провайдером CUDA."
	fi
	if use rocm; then
		elog "ROCm провайдер устарел в ONNX Runtime начиная с 1.23.0 — для AMD GPU рекомендован MIGraphX."
	fi
}
