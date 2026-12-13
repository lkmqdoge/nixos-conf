{ pkgs, ... }:
let 
  runDiscordWithProxy = (pkgs.writeShellScriptBin "runDiscordWithProxy" ''
    exec ${pkgs.vesktop}/bin/vesktop --proxy-server="socks5://127.0.0.1:1080" "$@"
  '');

  runDiscordWithProxyDesktop = pkgs.makeDesktopItem {
    name = "desktopproxy";
    desktopName = "VesktopProxy";
    startupWMClass = "vesktop";
    icon = "vesktop";
    genericName = "Vesktop";
    exec = "runDiscordWithProxy";
  };
in
{
  home.packages = with pkgs; [
    # gui apps
    runDiscordWithProxy
    runDiscordWithProxyDesktop
    prismlauncher     # minecraft launcher
    kitty             # terminal emulator
    telegram-desktop  # fuck this app
    feh               # image viewer
    pwvucontrol       # sound control
    peazip            # gui archive viewer
    qbittorrent
    vlc
    obs-studio
    vesktop           # discord fork
    mcomix            # comic reader
    bruno             # api explorer
    keepassxc         # password manager
    syncthing

    krita
    (writeTextFile {
      name = "krita-thumbnailer";
      destination = "/share/thumbnailers/kra.thumbnailer";
      text = ''
        [Thumbnailer Entry]
        Exec=sh -c "${unzip}/bin/unzip -p %i preview.png > %o"
        MimeType=application/x-krita;
      '';
    })

    # libreoffice       # piece of shit
    onlyoffice-desktopeditors
    pinta # simple image editor
    easyeffects

    glib
    libnotify
    pamixer
    ffmpeg
    awww    # wallpapers
  
    mistral-vibe

    yt-dlp
    grc   # colorizer
    delta # better git pager
    bat   # better cat

    hyprshot
    grim 
    slurp 
    wl-clipboard 
  ];
}
