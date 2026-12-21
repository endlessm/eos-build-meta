kind: meson
description: |
  Endless OS installer (reformatter).

  This provides the `com.endlessm.Installer` application that the Endless OS
  patched gnome-initial-setup launches (see `gis_page_util_run_reformatter()`)
  to install the live image to disk, as well as the `run-mount-eosimages.mount`
  unit used to find the images on a reformatter USB stick.

sources:
- kind: git_repo
  url: github:endlessm/eos-installer.git
  track: master
  ref: bad879449a958ad3de8851bb7425f12013d4779b
- kind: git_module
  path: subprojects/libglnx
  url: gnome:libglnx.git
  ref: 8f2e676d9bf4d620e4b3e7b9b1cef382c1ae240f

build-depends:
- (@): gnome-build-meta.bst:include/gcc-for-recc.yml
- gnome-build-meta.bst:buildsystems/meson.bst
- freedesktop-sdk.bst:components/gettext.bst

depends:
- gnome-build-meta.bst:core-deps/udisks2.bst
- gnome-build-meta.bst:core/gnome-desktop.bst
- gnome-build-meta.bst:sdk/glib.bst
- gnome-build-meta.bst:sdk/gtk+-3.bst
- freedesktop-sdk.bst:components/gnupg.bst
- freedesktop-sdk.bst:components/systemd.bst
- freedesktop-sdk.bst:components/xz.bst
- freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
