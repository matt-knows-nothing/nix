{ config, pkgs, ... }:

{
	home = {
		username = "matt";
		homeDirectory = "/home/matt";
		stateVersion = "25.11";
	};
	programs.git = {
		enable = true;
		settings.user.name = "matt-knows-nothing";
		settings.user.email = "matt.rustfmt@gmail.com";
	};
	programs.neovim.enable = true;
	programs.bash = {
		enable = true;
		shellAliases = {
			monitor = "xrandr --output DP-2 --primary --mode 1920x1080 --rate 239.76 --right-of DP-0 --output DP-0 --mode 1920x1080 --rate 165";
		};
	};
	xdg.userDirs = {
		enable = true;
		createDirectories = true;
	};
	home.file.".config/qtile".source = ./src/x11-wm/qtile;

  home.packages = with pkgs; [
    xclip
    rofi
    ripgrep
    nil
    nixpkgs-fmt
    nodejs
    gcc
    alacritty
  ];
}
