# GTK/Qt themes, icons, cursors, fonts, gsettings
{ pkgs, ... }:
{
    qt.enable = true; # Qt integration (plugin search paths)

    gtk.iconCache.enable = true; # Automatic update of the desktop icon cache

    programs.dconf = {
        # Required for GTK/gsettings changes to persist and take effect on Wayland
        enable = true;

        # GTK defaults, read through gsettings (user settings override these)
        profiles.user.databases = [
            {
                settings."org/gnome/desktop/interface" = {
                    gtk-theme = "Arc-Dark";
                    icon-theme = "Papirus-Dark";
                    cursor-theme = "Adwaita";
                    cursor-size = pkgs.lib.gvariant.mkInt32 24;
                    font-name = "Inter 11";
                    color-scheme = "prefer-dark";
                };
            }
        ];
    };

    fonts.packages = [
        pkgs.corefonts # Times New Roman, Arial, Courier New, etc.
        pkgs.inter # GUI Font
        pkgs.nerd-fonts.jetbrains-mono # Terminal Font
        pkgs.noto-fonts-emoji-blob-bin # Emoji Font
    ];

    environment = {

        etc = {
            # The same GTK defaults for apps that read settings.ini (e.g. under XWayland)
            "xdg/gtk-3.0/settings.ini".text = ''
                [Settings]
                gtk-theme-name=Arc-Dark
                gtk-icon-theme-name=Papirus-Dark
                gtk-cursor-theme-name=Adwaita
                gtk-cursor-theme-size=24
                gtk-font-name=Inter 11
                gtk-application-prefer-dark-theme=true
            '';

            # Default Kvantum theme (a file in ~/.config/Kvantum overrides it)
            "xdg/Kvantum/kvantum.kvconfig".text = ''
                [General]
                theme=KvArcDark
            '';
        };

        # Link GSettings schemas, icons and themes into the system profile
        pathsToLink = [
            "/share/gsettings-schemas"
            "/share/icons"
            "/share/themes"
        ];

        sessionVariables = {
            # GTK
            GSETTINGS_SCHEMA_DIR = "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}/glib-2.0/schemas";
            GDK_WAYLAND_DISABLE = "ext_background_effect_manager_v1"; # Bring back blur in Hyprland

            # Qt
            # Set here so apps launched outside a shell (e.g. from Wofi) get it too.
            QT_QPA_PLATFORMTHEME = "qt6ct"; # qt5ct also answers to this name

            # Cursor
            HYPRCURSOR_SIZE = "24";
            HYPRCURSOR_THEME = "Adwaita";
            XCURSOR_SIZE = "24";
            XCURSOR_THEME = "Adwaita";
        };
        systemPackages = [
            /*nixfmt:disable*/
			# GTK
            pkgs.glib                      # Provides gsettings CLI
            pkgs.gsettings-desktop-schemas # Provides org.gnome.desktop.interface schemas
            pkgs.arc-theme                 # Provides Arc-Dark GTK theme
            pkgs.papirus-icon-theme        # Provides Papirus-Dark icons
            /*nixfmt:enable*/

            # Qt
			# platform theme (qt5ct/qt6ct) and Kvantum style, for Qt 5 and Qt 6
            pkgs.libsForQt5.qt5ct
            pkgs.qt6Packages.qt6ct
            pkgs.libsForQt5.qtstyleplugin-kvantum
            pkgs.qt6Packages.qtstyleplugin-kvantum
        ];
    };
}
