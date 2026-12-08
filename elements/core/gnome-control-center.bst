# utils/update-elements.sh: Derived from gnome-build-meta.bst 51.0 gnome-control-center.bst

kind: meson

sources:
- kind: git_repo
  url: github:endlessm/gnome-control-center.git
  track: 257-rebase-g-c-c-51
  ref: a3a43f1e5360aa1e4909ca168280f6186d68df38
- kind: git_repo
  url: gnome:libgnome-volume-control.git
  directory: subprojects/gvc
  ref: d2442f455844e5292cb4a74ffc66ecc8d7595a9f
- kind: git_repo
  url: gnome:libgxdp.git
  directory: subprojects/libgxdp
  ref: df896e3412b749947bc6f62a91a1aac8e6b6d19b

build-depends:
- (@): gnome-build-meta.bst:include/gcc-for-recc.yml
- gnome-build-meta.bst:buildsystems/meson.bst
# These two are more like runtime deps of the tests suite
- gnome-build-meta.bst:core-deps/setxkbmap.bst
- gnome-build-meta.bst:core-deps/xvfb.bst
- gnome-build-meta.bst:sdk/gtk-doc.bst
- gnome-build-meta.bst:sdk/blueprint-compiler.bst

runtime-depends:
- gnome-build-meta.bst:core-deps/power-profiles-daemon.bst

depends:
- gnome-build-meta.bst:core-deps/NetworkManager.bst
- gnome-build-meta.bst:core-deps/accountsservice.bst
- gnome-build-meta.bst:core-deps/colord-gtk.bst
- gnome-build-meta.bst:core-deps/colord.bst
- gnome-build-meta.bst:core-deps/gnome-online-accounts.bst
- gnome-build-meta.bst:core-deps/gsound.bst
- gnome-build-meta.bst:core-deps/ibus-daemon.bst
- gnome-build-meta.bst:core-deps/libgtop.bst
- gnome-build-meta.bst:core-deps/libnma.bst
- gnome-build-meta.bst:core-deps/malcontent.bst
- gnome-build-meta.bst:core-deps/samba.bst
- gnome-build-meta.bst:core-deps/system-config-printer.bst
- gnome-build-meta.bst:core-deps/udisks2.bst
- gnome-build-meta.bst:core-deps/upower.bst
- gnome-build-meta.bst:core-deps/boltd.bst
- gnome-build-meta.bst:core/gnome-bluetooth.bst
- gnome-build-meta.bst:core/gnome-color-manager.bst
- gnome-build-meta.bst:core/gnome-desktop.bst
- gnome-build-meta.bst:core/gnome-settings-daemon.bst
- gnome-build-meta.bst:core/tecla.bst
- gnome-build-meta.bst:sdk/adwaita-icon-theme.bst
- gnome-build-meta.bst:sdk/gdk-pixbuf.bst
- gnome-build-meta.bst:sdk/glib.bst
- gnome-build-meta.bst:sdk/gsettings-desktop-schemas.bst
- gnome-build-meta.bst:sdk/gtk.bst
- gnome-build-meta.bst:sdk/libadwaita.bst
- freedesktop-sdk.bst:components/gstreamer.bst
- freedesktop-sdk.bst:components/libwacom.bst
- freedesktop-sdk.bst:components/modemmanager.bst
- freedesktop-sdk.bst:components/pwquality.bst
- freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
- eos/eos-metrics.bst

variables:
  meson-local: >-
    -Ddocumentation=true
    -Dmalcontent=true
    -Dprivileged_group=sudo
    -Dsnap=false
