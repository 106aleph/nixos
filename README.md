## 構成

```
.
├── flake.nix
├── flake.lock
├── .gitignore
├── hosts/
│   └── x13/                  # ホスト固有設定
│       ├── default.nix
│       └── hardware-configuration.nix
├── modules/                  # NixOS モジュール
│   ├── nix.nix
│   ├── laptop.nix
│   ├── chrome.nix
│   ├── tailscale.nix
│   ├── files.nix
│   ├── mic-relay.nix
│   └── editor.nix
└── home/                     # home-manager
    ├── default.nix
    ├── apps.nix
    ├── shell.nix
    ├── media.nix
    ├── mime.nix
    ├── noctalia.nix
    ├── noctalia/
    │   └── config.toml
    └── niri/
        └── config.kdl
```
