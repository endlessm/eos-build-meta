kind: manual

build-depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-make.bst

depends:
- eos/gnome-shell-ext-auto-activities.bst
- eos/gnome-shell-ext-dash-to-dock.bst
- eos/gnome-shell-ext-just-perfection.bst
- eos/gnome-shell-ext-overlay-application-view.bst
- eos/gnome-shell-ext-overview-background.bst

config:
  install-commands:
    - |
      install -Dm644 -t "%{install-root}%{datadir}/glib-2.0/schemas" \
        50_eos-shell-extensions.gschema.override

sources:
- kind: local
  path: files/gnome-shell-extensions
