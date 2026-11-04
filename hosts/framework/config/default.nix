{
  inputs,
  lib,
  ...
}:
with lib;
let
  inherit (inputs) nixos-hardware;
  inherit (nixos-hardware.nixosModules) framework-intel-core-ultra-series3;
in
{
  imports = with inputs; [
    framework-intel-core-ultra-series3
    disko.nixosModules.default
    ./hardware.nix
    ./disko.nix
  ];

  self.docker.enable = true;
  self.gui.enable = true;
  self.gui.login.scale = 1.25;
  self.nas.enable = true;
  self.secrets.enable = true;
  self.defaults.enable = true;
  self.gaming.enable = true;

  # OS integration with framework specific things
  hardware.framework.enableKmod = true;

  # automatic firmware updates
  services.fwupd.enable = true;

  # xremap host config.
  boot.kernelModules = [ "uinput" ];
  hardware.uinput.enable = true;

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  self.defaults.boot.enable = mkForce false;

  system.stateVersion = "26.05";

  # Temporary for an assignment:
  virtualisation.virtualbox.host.enable = true;
  users.extraGroups.vboxusers.members = [
    "tygo"
  ];
}
