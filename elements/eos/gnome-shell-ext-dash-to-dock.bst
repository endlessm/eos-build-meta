kind: make

sources:
- kind: git_repo
  url: github:micheleg/dash-to-dock.git
  track: extensions.gnome.org-v*
  ref: extensions.gnome.org-v111-0-g4f3543407fa7a866cb933a114342832a17da6f91

build-depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-make.bst

depends:
- freedesktop-sdk.bst:components/gettext.bst
- gnome-build-meta.bst:sdk-deps/sassc.bst
- gnome-build-meta.bst:core/gnome-shell.bst

config:
  install-commands:
    - |
      DESTDIR=%{install-root} %{make-install}
