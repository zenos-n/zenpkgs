{ config, lib, pkgs, utils, ... }:
{
  config = lib.mkIf config.services.desktopManager.gnome.enable {
    environment.systemPackages = utils.removePackagesByName
      [ pkgs.gnome-kra-ora-thumbnailer ] config.environment.gnome.excludePackages;

    # NixOS installs pkgs.sushi as both a program and a D-Bus service.
    nixpkgs.overlays = [
      (final: prev: {
        sushi = prev.sushi.overrideAttrs (old: {
          patches = (old.patches or [ ]) ++ [
            (final.replaceVars ./sushi-krita.patch {
              python = final.python3.interpreter;
              extract = ./krita-preview.py;
            })
          ];
        });
      })
    ];
  };
}
