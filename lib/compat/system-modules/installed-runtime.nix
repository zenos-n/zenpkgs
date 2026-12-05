# Internal lowering support for the public system.installed-base module.
{
  config,
  lib,
  pkgs,
  zenpkgsRevision ? "unknown",
  ...
}:
let
  enabled = config.zenos.system.installed-base.enable;
  oobe = config.zenos.system.oobeMode;
  releaseVersion = builtins.head (lib.splitString " " config.zenos.system.version.full);
  zenpkgsHash = builtins.substring 0 7 zenpkgsRevision;
  displayVersion = "${releaseVersion} (${zenpkgsHash})";
  users = lib.filterAttrs (_: user: user.enable && user.isNormalUser) config.users.users;
  hooks = import ../../installer-boot.nix {
    inherit pkgs lib;
    bootPackage = pkgs.zenos.byCategories.theming.system.zenos-plymouth.override {
      distroName = "ZenOS";
      releaseVersion = "1.0.0Nb";
      deviceName = config.networking.hostName;
    };
    refindInstaller = pkgs.zenos.byCategories.system.zenos-refind-installer;
    refindTheme = pkgs.zenos.byCategories.theming.system.zenos-refind-theme;
  };
  zenfs = import ../../zenfs-runtime.nix {
    managedUsers = lib.mapAttrs (_: user: { inherit (user) home group; }) users;
    includeBootAlias = true;
  };
in
{
  imports = [ ../../legacy-openal.nix ];

  config = lib.mkMerge [
    {
      # Keep public defaults outside mkIf enabled: zenos is a single submodule,
      # so conditioning definitions inside it on itself creates a fixed-point loop.
      zenos.system.zenfs.enable = lib.mkDefault enabled;
      zenos.system.boot.verbose.enable = lib.mkDefault enabled;
      zenos.system.nix.monitor.enable = lib.mkDefault enabled;
    }
    (lib.mkIf enabled (
      lib.mkMerge [
        (zenfs { inherit config lib pkgs; }).config
        hooks.common
        (hooks.installed { inherit config; })
        {
          # rEFInd 0.14.2 needs the complete GNU-EFI 4 ABI fix; the older
          # nixpkgs compatibility patch compiles but can hang before the menu.
          nixpkgs.overlays = [ (_final: previous: {
            refind = previous.refind.overrideAttrs (old: {
              patches = builtins.filter
                (patch: !(lib.hasSuffix "gnu-efi-4-compat.patch" (toString patch)))
                (old.patches or []) ++ [
                  (previous.fetchurl {
                    name = "gnu-efi-4-compat-fixed.patch";
                    url = "https://gitlab.archlinux.org/toolybird/refind/-/raw/d136a25fba9bab19f9d72f8f1cab40243d009c62/gnu-efi-4-compat.patch";
                    hash = "sha256-dYr8RCiY07Zg1caLmtMgSRhr8HQghxp3zubqenYrMaY=";
                  })
                ];
            });
          }) ];

          services.openssh = lib.mkIf (!oobe) {
            enable = lib.mkDefault true;
            openFirewall = lib.mkDefault true;
            settings = {
              KbdInteractiveAuthentication = false;
              PasswordAuthentication = lib.mkDefault true;
              PermitEmptyPasswords = false;
              PermitRootLogin = "no";
            };
          };
          users.users.root.hashedPassword = lib.mkDefault "!";
          system.image.version = lib.mkDefault config.system.nixos.label;
          system.nixos = {
            distroId = lib.mkDefault "zenos";
            distroName = lib.mkDefault "ZenOS";
            version = displayVersion;
            versionSuffix = "";
            label = "${releaseVersion}-${zenpkgsHash}";
            vendorId = lib.mkDefault "zenos";
            vendorName = lib.mkDefault "ZenOS";
            extraOSReleaseArgs = {
              LOGO = "zenos";
              BUILD_ID = "${releaseVersion}-${zenpkgsHash}";
              CPE_NAME = "cpe:/o:zenos:zenos:${releaseVersion}";
              VERSION = displayVersion;
              VERSION_ID = releaseVersion;
              VERSION_CODENAME = "";
              PRETTY_NAME = "ZenOS ${displayVersion}";
            };
            extraLSBReleaseArgs = {
              DISTRIB_DESCRIPTION = "ZenOS ${displayVersion}";
              DISTRIB_ID = "ZenOS";
              DISTRIB_RELEASE = releaseVersion;
            };
          };
          xdg.portal.extraPortals = lib.optionals (
            !config.services.desktopManager.gnome.enable && !config.services.desktopManager.plasma6.enable
          ) [ pkgs.xdg-desktop-portal-gtk ];
          time.timeZone = lib.mkDefault "UTC";
          i18n.defaultLocale = lib.mkDefault "en_US.UTF-8";
          console.keyMap = lib.mkDefault "us";
          programs.zsh.interactiveShellInit = ''
            for word_keymap in emacs viins; do
              bindkey -M "$word_keymap" '^[[1;5D' backward-word
              bindkey -M "$word_keymap" '^[[1;5C' forward-word
              bindkey -M "$word_keymap" '^[[5D' backward-word
              bindkey -M "$word_keymap" '^[[5C' forward-word
            done
            unset word_keymap
          '';
          hardware.graphics.enable = lib.mkDefault true;
          hardware.graphics.enable32Bit = lib.mkIf (
            lib.any (package: lib.getName package == "steam") config.environment.systemPackages
          ) (lib.mkDefault true);
          services.pipewire.alsa.support32Bit = lib.mkDefault true;
          services.masterfulGestures = {
            enable = lib.mkDefault true;
            user = lib.mkDefault "masterful-gestures";
          };
          # Input emulation needs device access, not a particular login session.
          # A stable service account also avoids a recursive dependency between
          # the backend's dynamic users.users key and normal-user discovery.
          users.users.masterful-gestures = lib.mkIf (
            config.services.masterfulGestures.enable
            && config.services.masterfulGestures.user == "masterful-gestures"
          ) {
            isSystemUser = true;
            group = "input";
          };
          services.fwupd.enable = lib.mkDefault true;
          services.fstrim.enable = lib.mkDefault true;
          services.qemuGuest.enable = lib.mkDefault true;
          zramSwap.enable = lib.mkDefault true;
          nix.settings.auto-optimise-store = true;
          nix.gc = {
            automatic = true;
            dates = "weekly";
            options = "--delete-older-than 14d";
          };
          environment.systemPackages = [
            pkgs.zenos.byCategories.theming.system.fastfetch
            pkgs.nixos-rebuild
            pkgs.zenos.byCategories.apps.system.zenos.zenos-rebuild
            pkgs.zenos.byCategories.theming.system.zenos-branding
          ];
          environment.sessionVariables = {
            XDG_CONFIG_HOME = "$HOME/.private/Config";
            XDG_DATA_HOME = "$HOME/.private/Packages";
            XDG_CACHE_HOME = "$HOME/.private/Live";
            XDG_STATE_HOME = "$HOME/.private/State";
          };
          fonts = {
            packages = [
              pkgs.zenos.byCategories.apps.fonts.atkinson-hyperlegible
              pkgs.nerd-fonts.atkynson-mono
              pkgs.zenos.byCategories.apps.fonts.inter
              pkgs.zenos.byCategories.theming.fonts.zero.regular
              pkgs.zenos.byCategories.theming.fonts.zero.mono-thin
            ];
            fontconfig.defaultFonts = {
              sansSerif = lib.mkDefault [ "Atkinson Hyperlegible" ];
              monospace = lib.mkDefault [ "AtkynsonMono NF" ];
            };
          };
          home-manager = {
            useGlobalPkgs = lib.mkForce true;
            useUserPackages = lib.mkForce false;
            users = lib.mapAttrs (_: user: {
              home = {
                stateVersion = lib.mkDefault "26.05";
                username = lib.mkDefault user.name;
                homeDirectory = lib.mkDefault user.home;
                packages = [
                  pkgs.zenos.byCategories.apps.browsers.gnosis
                  pkgs.zenos.byCategories.apps.terminal.blankbox
                ];
                sessionVariables.TERMINAL = lib.mkDefault "${pkgs.zenos.byCategories.apps.terminal.blankbox}/bin/blankbox";
              };
              xdg = {
                enable = true;
                terminal-exec = {
                  enable = lib.mkDefault true;
                  settings = {
                    default = lib.mkDefault [ "com.neg-zero.Blankbox.desktop" ];
                    GNOME = lib.mkDefault [ "com.neg-zero.Blankbox.desktop" ];
                  };
                };
                mimeApps = {
                  enable = lib.mkDefault true;
                  defaultApplications = lib.genAttrs [
                    "x-scheme-handler/http" "x-scheme-handler/https"
                    "text/html" "application/xhtml+xml"
                  ] (_: lib.mkDefault [ "com.neg-zero.Gnosis.desktop" ]);
                };
                configHome = "${user.home}/.private/Config";
                dataHome = "${user.home}/.private/Packages";
                cacheHome = "${user.home}/.private/Live";
                stateHome = "${user.home}/.private/State";
              };
            }) users;
          };
          systemd.tmpfiles.rules = [ "d /etc/ZenOS 0755 root root -" ];
        }
      ]
    ))
  ];
}
