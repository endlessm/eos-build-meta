kind: manual

sources:
- kind: git_repo
  url: github:howbea/overview-background.git
  track: main
  ref: 2ba5bb637bd5201a58155ba7b32c314b77a9e66e
# Declare GNOME Shell 51 support.
# https://github.com/howbea/Overview-Background/pull/16
- kind: patch
  path: patches/gnome-shell-ext-overview-background/0001-metadata-Support-GNOME-51.patch

build-depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-make.bst

depends:
- gnome-build-meta.bst:core/gnome-shell.bst

config:
  build-commands:
  - gnome-extensions pack overviewbackground\@github.com.orbitcorrection
  install-commands:
  - gnome-extensions install --force overviewbackground\@github.com.orbitcorrection.shell-extension.zip
  - mkdir -p %{install-root}/usr/share/gnome-shell/extensions/overviewbackground@github.com.orbitcorrection/
  - |
    cp -Rf \
      ~/.local/share/gnome-shell/extensions/overviewbackground@github.com.orbitcorrection \
      %{install-root}/usr/share/gnome-shell/extensions/
  - |
    mkdir -p %{install-root}/usr/share/glib-2.0/schemas
    cp overviewbackground@github.com.orbitcorrection/schemas/org.gnome.shell.extensions.ob.gschema.xml \
      %{install-root}/usr/share/glib-2.0/schemas/
