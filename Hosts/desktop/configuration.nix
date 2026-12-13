{ pkgs, lib, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ../../nixos
  ];

  services.xserver.videoDrivers = [ "amdgpu" ];

  modules.nixos.gaming.enable = true;
  modules.nixos.useTablet.enable = true;
  modules.nixos.system.useVirtualisation.enable = true; 
  modules.nixos.system.useBluetooth.enable = true; 
  # services.v2raya.enable = true;

  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;
  hardware.amdgpu.initrd.enable = true;
  hardware.amdgpu.overdrive.enable = true;
  hardware.amdgpu.overdrive.ppfeaturemask = "0xffffffff";
  services.lact.enable = true;

  networking.firewall.allowedTCPPorts = [ 50505 ];
  networking.firewall.allowedUDPPorts = [ 50505 ];

  services.logmein-hamachi.enable = true;
  programs.haguichi.enable = true;

  services.resolved.enable = true;
  environment.systemPackages = with pkgs; [
    xray
    v2rayn
    lm_sensors
  ];
}
