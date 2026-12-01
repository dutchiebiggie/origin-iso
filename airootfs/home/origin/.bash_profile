# Start Sway automatically on the first console
if [ -z "$WAYLAND_DISPLAY" ] && [ "$(tty)" = "/dev/tty1" ]; then
  # In a VM there is no real GPU: use software rendering
  if systemd-detect-virt -q; then
    export WLR_RENDERER=pixman
    export WLR_NO_HARDWARE_CURSORS=1
  fi
  exec sway
fi
