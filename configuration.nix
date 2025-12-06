{ config, lib, pkgs, ... }:
{
  imports =
    [ 
    ./hardware-configuration.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
  time.timeZone = "Europe/London";
  hardware.graphics.enable = true; # OpenGL
  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = false;
    powerManagement.finegrained = false;
    open = false;
    nvidiaSettings = true;
  };

  services.xserver = {
    enable = true;
    autoRepeatDelay = 200;
    autoRepeatInterval = 35;
    videoDrivers = [ "nvidia" ];
    windowManager = {
      dwm = {
        enable = true;
        package = pkgs.dwm.overrideAttrs {
          src = ./src/x11-wm/dwm;
          version = "6.5";
        };
      };
      qtile.enable = true;
    };
  };

  nixpkgs.config.allowUnfree = true;
  services.displayManager = {
    ly.enable = true;
  };
  
    services.xserver.displayManager.sessionCommands = ''
      xrandr --output DP-2 --primary --mode 1920x1080 --rate 239.76 --right-of DP-0 --output DP-0 --mode 1920x1080 --rate 165
    '';
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  users.users.matt = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]; 
    packages = with pkgs; [
      tree
    ];
  };

  programs.firefox.enable = true;
  environment.systemPackages = with pkgs; [
    vim 
    wget
  ];
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  system.stateVersion = "25.11"; 
}

