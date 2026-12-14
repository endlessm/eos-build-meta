kind: manual

sources:
- kind: git_repo
  url: gnome_gitlab:jrahmatzadeh/just-perfection.git
  track: main
  ref: 0abc2aba5d2469d91dac1cb445b11f7e2cfaaf24

build-depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-make.bst

depends:
- freedesktop-sdk.bst:components/gettext.bst
- gnome-build-meta.bst:core/gnome-shell.bst

config:
  install-commands:
  - ./scripts/build.sh -i
  - mkdir -p %{install-root}/usr/share/gnome-shell/extensions/just-perfection-desktop@just-perfection/
  - |
    cp -Rf \
      ~/.local/share/gnome-shell/extensions/just-perfection-desktop@just-perfection \
      %{install-root}/usr/share/gnome-shell/extensions/
  - |
    mkdir -p %{install-root}/usr/share/glib-2.0/schemas
    cp src/schemas/org.gnome.shell.extensions.just-perfection.gschema.xml \
      %{install-root}/usr/share/glib-2.0/schemas/
