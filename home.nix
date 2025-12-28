{ config, pkgs, ... }:

{
	home.username = "robyn";
	home.homeDirectory = "/home/robyn";
	home.stateVersion = "25.11";

	programs.bash = {
		enable = true;
		shellAliases = {
			testOS = "echo robynOS is functional";
		};

		#Enable hyprland at boot
		profileExtra = ''
			if [ -z "$WAYLAND_DISPLAY" ] && [ "$XDG_VTNR" = 1 ]; then
				exec hyprland
			fi
		'';
	};

	programs.git = {
		enable = true;
		settings = {
			user = {
				name = "robyn";
				email = "robynblack01@gmail.com";
			};
		};
	};

	#home.file.".config/nvim".source = ./config/nvim;
	xdg.configFile."hypr" = {
		source = config.lib.file.mkOutOfStoreSymlink "/home/robyn/dotfiles/config/hypr/";
		recursive = true;
	};

	home.packages = with pkgs; [
		neovim
		nil
		nixpkgs-fmt
		nodejs
		gcc
		kdePackages.dolphin

		#hypr packages
		hyprpaper
		waybar
		wofi
	];
}
