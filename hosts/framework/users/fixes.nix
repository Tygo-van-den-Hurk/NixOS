{
  # I don't like this program at all.
  self.cli.miscellaneous.zellij.enable = false;
  
  # atuin sometimes causes bash to hang forever.
  programs.atuin.enable = false;
  
  # Does not work with UWSM login etc.
  wayland.windowManager.hyprland.systemd.enable = false;
}
