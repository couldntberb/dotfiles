{ config, pkgs, ... }:

{
	home.username = "robyn";
	home.homeDirectory = "/home/robyn";
	programs.git.enable = true;
	home.stateVersion = "25.11";
	programs.bash = {
		enable = true;
		shellAliases = {
			testOS = "echo robynOS is functional";
		};
		#profileExtra = ''
		#	if [ -z "$WAYLAND_DISPLAY" ] && [ "$XDG_VTNR" = 1 ]; then
		#		exec hyprland
		#	fi
		#'';
	};
}
