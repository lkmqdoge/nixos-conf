{pkgs, ...}: {
  programs.thunar.enable = true;
  programs.xfconf.enable = true;

  programs.thunar.plugins = builtins.attrValues {
    inherit (pkgs) 

    thunar-vcs-plugin;
  };

  environment.systemPackages = with pkgs; [
    dosfstools
  ];

  services.gvfs.enable = true;    # Mount, trash, and other functionalities
  services.tumbler.enable = true; # Thumbnail support for images
}
