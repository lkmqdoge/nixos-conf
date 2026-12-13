{ pkgs, lib, ... }:
let
  inherit (lib) mkMerge;

  buildDotnetGlobalTool = pkgs.dotnetCorePackages.buildDotnetGlobalTool;
  easy-dotnet = buildDotnetGlobalTool {
    pname = "EasyDotnet";
    executables = [ "dotnet-easydotnet" ]; 
    version = "3.4.38";
    nugetHash = "sha256-kef7DvRo7RFdgvYpmUeQalGk1PCU81nm6JUzqeos45w=";

    meta = {
      description = "Easy Dotnet Server is the lightweight C# JSON-RPC server powering the easy-dotnet.nvim Neovim plugin";
      homepage = "https://github.com/GustavEikaas/easy-dotnet-server";
      license = lib.licenses.mit;
      platforms = lib.platforms.linux;
    };
  };
in
{
  home.packages = mkMerge [
    (with pkgs; [
      tokei # count your code
      jdk
      protobuf
      zig

      # nix
      deadnix # finds and remove unused nix code
      nix-melt # A TUI flake.lock viewer
      nix-tree # A TUI to visualize the dependency graph of a nix derivation

      # python
      uv

      # c/c++/asm
      gcc
      cmake
      gdb

      # Web development
      typescript
      pnpm
      nodejs_24

      # android
      gradle
      kotlin
      android-cli
      android-studio

      # dotnet
      dotnet-sdk_10
      netcoredbg
      dotnet-ef
      easy-dotnet
    ])
  ];
}
