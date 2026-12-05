/*nixfmt:disable*/
{ pkgs, globals, lib, ... }:
/*nixfmt:enable*/
let
    # Custom xdg-open wrapper calling handlr
    custom-xdg-open = pkgs.writeShellScriptBin "xdg-open" ''
        exec ${lib.getExe pkgs.handlr-regex} open "$@"
    '';
in
{
    programs = {
        kdeconnect.enable = true; # Phone integration
        obs-studio.enable = true; # Screen recording and streaming
        steam.enable = true;

        ## Default graphical packages
        waybar.enable = true; # Status bar (also starts it with the session)
    };

    users.users.${globals.username}.packages = [
        # Opening files and links
        custom-xdg-open
        pkgs.handlr-regex

		/*nixfmt:disable*/

		## Default graphical packages
        pkgs.rofi # App Launcher
        pkgs.wofi # App Launcher # currently using this one

        ## Default Apps
		pkgs.pcloud        # Cloud Storage service
		pkgs.proton-vpn    # VPN
		pkgs.qalculate-gtk # Calculator
		pkgs.qbittorrent   # BitTorrent Client
		pkgs.zathura       # PDF Viewer
	    pkgs.obsidian      # Note Taking App
        pkgs.ghostty       # Terminal
        pkgs.gimp          # Image Editor
        pkgs.gthumb        # Image Viewer
        pkgs.mpv           # Video Player
        pkgs.nemo          # File Manager
        pkgs.${globals.browser} # Browser
    	pkgs.onlyoffice-desktopeditors # Office Suite

		/*nixfmt:enable*/
        pkgs.lutris # Game launcher
        pkgs.ppsspp # PSP emulator
        pkgs.protonup-qt # Proton version manager
        pkgs.showmethekey # Shows key presses on screen
    ];

    environment.sessionVariables.BROWSER = "${globals.browser}";
}
