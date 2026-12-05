{ pkgs, ... }:
{
    programs = {
        hyprland = {
            enable = true;
            withUWSM = true; # So systemd knows when that session starts
            xwayland.enable = true;
        };
        hyprlock.enable = true; # Screen locker
    };

    services = {
        displayManager.defaultSession = "hyprland-uwsm";
        hypridle.enable = true; # Idle daemon
    };

    # Enable XDG Portals (Required for Hyprland to launch screens/workspaces properly)
    xdg.portal = {
        enable = true;
        extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    };

    # Polkit and its GNOME authentication agent, started on login
    security.polkit.enable = true;
    systemd.user.services.polkit-gnome-authentication-agent-1 = {
        description = "polkit-gnome-authentication-agent-1";
        wantedBy = [ "graphical-session.target" ];
        wants = [ "graphical-session.target" ];
        after = [ "graphical-session.target" ];
        serviceConfig = {
            ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
            Restart = "on-failure";
            RestartSec = 1;
            TimeoutStopSec = 10;
        };
    };

    environment = {
        systemPackages = [ pkgs.qt6.qtwayland ]; # Wayland support for Qt 6 apps
        sessionVariables = {
            XDG_CURRENT_DESKTOP = "Hyprland";
            XDG_SESSION_TYPE = "wayland";
            XDG_SESSION_DESKTOP = "Hyprland";
            NIXOS_OZONE_WL = "1"; # Hints electron apps to use Wayland
        };
    };
}
