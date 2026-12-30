{
  nixpkgs.overlays = [
    (final: prev: {
      android-studio = prev.android-studio.overrideAttrs (old: {
        nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ final.makeWrapper ];
        buildCommand = old.buildCommand + ''
          wrapProgram $out/bin/android-studio --set QT_QPA_PLATFORM xcb
        '';
      });
    })
  ];
}
