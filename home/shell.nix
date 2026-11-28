{
  programs.bash.profileExtra = ''
    if [ -z "$WAYLAND_DISPLAY" ] && [ -z "$NIRI_AUTOSTART" ] && [ "$(tty)" = /dev/tty1 ]; then
      export NIRI_AUTOSTART=1
      exec niri-session -l
    fi
  '';
}
