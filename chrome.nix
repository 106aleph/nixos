{ pkgs, ... }:

{
  environment.systemPackages = [
    (pkgs.google-chrome.override {
      commandLineArgs = [
        "--ozone-platform-hint=auto"
        "--enable-wayland-ime"
        "--wayland-text-input-version=3"
      ];
    })
  ];
}
