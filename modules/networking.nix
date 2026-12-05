{ pkgs, globals, ... }:
let
    # NetworkManager GUI without the tray applet or its autostart entry
    nm-editor = pkgs.runCommand "nm-connection-editor-only" { } ''
        mkdir -p $out/bin
        ln -s ${pkgs.networkmanagerapplet}/bin/nm-connection-editor $out/bin/
        ln -s ${pkgs.networkmanagerapplet}/share $out/share
    '';
in
{
    networking = {
        hostName = "nixos";
        networkmanager.enable = true; # Enables nmcli and nmtui
        firewall.enable = true;
    };

    users.users.${globals.username} = {
        packages = [ nm-editor ]; # GUI for network management
        extraGroups = [ "networkmanager" ];
    };
}
