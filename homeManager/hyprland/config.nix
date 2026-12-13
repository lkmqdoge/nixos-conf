{ lib, ... }: {
  wayland.windowManager.hyprland = {
    enable = true;
    package = null;
    portalPackage = null;

    systemd.variables = ["--all"];
    
    configType = "lua";
    extraConfig = builtins.readFile ./hyprland.lua;
  };
}

