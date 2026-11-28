{
  system,
  inputs,
  config,
  pkgs,
  lib,
  zen-browser,
  nixvim,
  ...
}:

let
  window-manager = import ../modules/window-manager/default.nix {
    inherit
      inputs
      config
      pkgs
      lib
      ;
  };
  shell = import ../modules/shell/default.nix {
    inherit
      inputs
      config
      pkgs
      lib
      nixvim
      ;
  };
  packages = import ../modules/packages/default.nix {
    inherit
      inputs
      config
      pkgs
      lib
      zen-browser
      ;
  };
in
{
  imports = [
    packages
    shell
    window-manager
  ];

  home = {
    username = "raph";
    homeDirectory = "/home/raph";
    stateVersion = "24.05";
    sessionVariables = {
      EDITOR = "nvim";
    };
  };

  shell = {
    enable = true;
    starship = true;
    git = true;
    nixvim = true;
    lazygit = true;
  };

  window-manager = {
    enable = true;
    hyprland = {
      enable = true;
      primaryMonitor = "DP-4";
      usingNVIDIA = true;
      monitors = [
        {
          output = "DP-4";
          mode = "3440x14400@175";
          position = "0x0";
          scale = 1.25;
          transform = 0;
        }
        {
          output = "";
          mode = "preferred";
          position = "auto";
          scale = 1;
        }
      ];
      workspaces = [ ];
    };
    hypridle = true;
    hyprlock = false;
    hyprpaper = false;
    vicinae = true;
    waybar = false;
    noctalia = true;
  };

  catppuccin = {
    enable = true;
    autoEnable = true;
    accent = "mauve";
    flavor = "mocha";
  };

  application = {
    enable = true;
    kitty = true;
    prismlauncher = true;
    vesktop = true;
    microsoft-edge = true;
    cisco-packet-tracer = false;
    libreoffice = true;
    obsidian = true;
    fonts = true;
    vlc = true;
    evince = true;
    imv = true;
    nautilus = true;
    zen = true;
    element = true;
    blender = true;
    godot = true;
    spice = true;
    virt-viewer = true;
  };
}
