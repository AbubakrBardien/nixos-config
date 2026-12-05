/*nixfmt:disable*/
{ globals, lib, pkgs, ... }:
/*nixfmt:enable*/
let
    # A user service that lives and dies with the graphical session
    service = command: {
        wantedBy = [ "graphical-session.target" ];
        partOf = [ "graphical-session.target" ];
        after = [ "graphical-session.target" ];
        serviceConfig = {
            ExecStart = command;
            Restart = "on-failure";
        };
    };
in
{
    hardware = {
        cpu.intel.updateMicrocode = true;
        enableAllFirmware = true; # Install extra hardware firmware
        brillo.enable = true; # Brightness and Keyboard Backlight control
    };

    services = {
        thermald.enable = true; # Intel Thermal Management Daemon
        udisks2.enable = true; # Disk mounting (used by udiskie)
        libinput.enable = true; # Touchpad support
        dunst.enable = true; # Notification Daemon
        printing.enable = true;
        gnome.gnome-keyring.enable = true; # Secrets storage
    };

    # Needed for brightness buttons to work
    users.users.${globals.username}.extraGroups = [ "video" ];

    systemd.user.services = {
        # Wallpaper daemon; needs awww on PATH to restore the last wallpaper
        awww = service "${pkgs.awww}/bin/awww-daemon" // {
            path = [ pkgs.awww ];
        };
        udiskie = service (lib.getExe pkgs.udiskie); # Disk automounter
    };
}
