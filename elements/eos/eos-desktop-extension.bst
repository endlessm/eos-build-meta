kind: meson
description: |
  Endless OS signature desktop GNOME Shell extension.

  Provides the Endless OS icon grid, which loads its default layouts from
  eos-shell-content.

sources:
- kind: git_repo
  url: github:endlessm/eos-desktop-extension.git
  track: master
  ref: b06004f925bdbc1f58f3f8de6a6a446a331afab8

build-depends:
- freedesktop-sdk.bst:components/gettext.bst
- freedesktop-sdk.bst:public-stacks/buildsystem-meson.bst
- gnome-build-meta.bst:sdk-deps/sassc.bst
- gnome-build-meta.bst:sdk/glib.bst

depends:
- gnome-build-meta.bst:core/gnome-shell.bst
- eos/eos-shell-content.bst
