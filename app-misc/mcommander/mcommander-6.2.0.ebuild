# Copyright 2026 Ilia Maslakov
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="M-Commander, a fork of GNU Midnight Commander with loadable panel plugins"
HOMEPAGE="https://github.com/blue-panels/mcommander"
SRC_URI="https://github.com/blue-panels/mcommander/releases/download/v${PV}/mcommander-${PV}.tar.gz"
S="${WORKDIR}/mcommander-${PV}"

LICENSE="GPL-3+"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="+arcmc +ftp +gpm +magic mongo +samba +sftp +shell-link +shell-ssh2 +slang"
REQUIRED_USE="shell-ssh2? ( shell-link )"

# M-Commander больше не блокирует app-misc/mc, так как устанавливает
# собственные исполняемые файлы (mcommander, mcedit6, mview, mdiff)
# и может сосуществовать с GNU Midnight Commander[reference:1].
COMMON_DEPEND="
	dev-libs/glib:2
	slang? ( sys-libs/slang )
	!slang? ( sys-libs/ncurses:0= )
	gpm? ( sys-libs/gpm )
	magic? ( sys-apps/file )
	samba? ( net-fs/samba )
	ftp? ( net-misc/curl )
	arcmc? ( app-arch/libarchive )
	mongo? ( dev-libs/mongo-c-driver )
	sftp? ( net-libs/libssh2 )
	shell-ssh2? ( net-libs/libssh2 )
"
RDEPEND="${COMMON_DEPEND}"
DEPEND="${COMMON_DEPEND}"
BDEPEND="
	sys-devel/gettext
	dev-build/meson
	virtual/pkgconfig
"

src_configure() {
	local meson_opts=(
		-Dbuildtype=plain
		-Doptimization=speed
		-Ddebug=false
		-Ddefault_library=shared
		-Dscreen=$(usex slang slang ncurses)
		-Dpanel_plugins_dir=/usr/$(get_libdir)/mcommander/panel-plugins
		-Deditor_plugins_dir=/usr/$(get_libdir)/mcommander/editor-plugins
		-Dmcterm=true
		$(use_enable gpm gpm_mouse)
		$(use_enable magic mctree_magic)
		$(use_enable samba panel_plugin_samba)
		$(use_enable ftp panel_plugin_ftp)
		$(use_enable arcmc panel_plugin_arcmc)
		$(use_enable mongo panel_plugin_mongo)
		$(use_enable sftp panel_plugin_sftp)
		$(use_enable shell-link panel_plugin_shell_link)
		$(use_enable shell-ssh2 shell_ssh2)
	)

	meson --prefix=/usr "${meson_opts[@]}" build
}

src_compile() {
	meson compile -C build
}

src_install() {
	meson install -C build --destdir="${D}"
	find "${D}" -name '*.la' -delete || die
	einstalldocs
}

DOCS=( CHANGELOG.md README.md )

pkg_postinst() {
	elog "M-Commander установлен как mcommander (короткий алиас: mc6)."
	elog "Редактор, просмотрщик и diff-просмотрщик доступны как mcedit6, mview и mdiff."
	elog "Пакет может сосуществовать с app-misc/mc, так как использует собственные имена."
}
