kind: make

sources:
- kind: git_repo
  url: github:CleoMenezesJr/auto-activities.git
  track: main
  ref: v49.0-0-gd3e2b7f0f0a60130a62ad4e071e31ba2f90698f8
- kind: patch
  path: patches/gnome-shell-ext-auto-activities/0001-metadata-Support-GNOME-Shell-50-and-51.patch

build-depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-make.bst

depends:
- gnome-build-meta.bst:core/gnome-shell.bst

config:
  install-commands:
    - |
      DESTDIR=%{install-root} %{make-install}
    - |
      mkdir -p %{install-root}/usr/share/glib-2.0/schemas
      cp schemas/org.gnome.shell.extensions.auto-activities.gschema.xml \
        %{install-root}/usr/share/glib-2.0/schemas/
