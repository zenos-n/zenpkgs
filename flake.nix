{
  description = "ZenPkgs - The Core Dependency Hub for ZenOS";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-codex.url = "github:NixOS/nixpkgs/master";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    disko = {
      url = "github:nix-community/disko/v1.13.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixos-hardware.url = "github:nixos/nixos-hardware/31cc5f4d9b9ba601071e8b8504601b9b176e2756";
    nix-flatpak.url = "github:gmodena/nix-flatpak/v0.7.0";
    # Upstream release tags predate its flake, so pin the latest commit.
    jovian.url = "github:Jovian-Experiments/Jovian-NixOS/23be28be9808ebc8f8bf1da5eed673fd6c6b62bc";
    nix-gaming.url = "github:fufexan/nix-gaming/7504a53ba97299b8d0536625aec3683aca8a700f";
    vsc-extensions.url = "github:nix-community/nix-vscode-extensions/10cb8298d5bf73196c70f7ba25a7aac01d3b9b4f";
    nixcord.url = "github:kaylorben/nixcord/2f2c1f3be0e90ccc8a083d1b83ebf2ebb4e1edff";
    nix-minecraft.url = "github:Infinidoge/nix-minecraft/d3d8c17890760791f755b122eac30b19ea74443c";
    nur = {
      url = "github:nix-community/NUR/b3d988c4a22356f4bbffec07952f30c7771509cb";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    masterful-gestures = {
      url = "github:doromiert/masterful-gestures/36078418bdf87aa77d03ad9190bd1638c6f60966";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixpkgs-emulators.url = "github:NixOS/nixpkgs/205fd4226592cc83fd4c0885a3e4c9c400efabb5";
    nixpkgs-popcorn.url = "github:NixOS/nixpkgs/1c3fe55ad329cbcb28471bb30f05c9827f724c76";
    # Keep the browser's locked Nixpkgs: native Brave patches require its exact binary.

    nixpwamaker = {
      url = "github:doromiert/nixpwamaker/b67ee291d8caf8698df7e58913eed0f5ac6039ff";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    source-plymouth = {
      url = "github:zenos-n/plymouth-theme/b7040721520bc2c7bb3e9aba6de21cbe2bb5636f";
      flake = false;
    };
    source-monogram = { url = "github:doromiert/monogram-desktop/689901c4888a73cdfa245ee61204fbc6f509087f"; flake = false; };
    source-keyslot = { url = "github:zenos-n/keyslot/ef688b064a429c0190b99b2359745857355207b6"; flake = false; };
    source-keyslot-extension = { url = "github:doromiert/keyslot-gnome-extension/bf9e1091915885342f9ba65811ec233fa1cb5a63"; flake = false; };
    source-galeria = { url = "github:zenos-n/galeria/43c7352225f0a3a8c4cca3dd7a32e18962c62497"; flake = false; };
    source-galeria-extension = { url = "github:zenos-n/galeria-gnome-extension/2c7112823e7074fcbc2fc22dff6b89ad6553a754"; flake = false; };
    source-nzportable = { url = "github:zenos-n/nzportable/1102b7067b62883faa94a35b53fd5199943fec38"; flake = false; };
    source-rebuild = {
      url = "github:zenos-n/zenos-rebuild/main";
      flake = false;
    };
    source-recovery = {
      url = "github:zenos-n/zenos-recovery-tools/cbde70da98e573dc42d325245370d99e37997017";
      flake = false;
    };
    source-refind-installer = {
      url = "github:zenos-n/zenos-refind-installer/0908c40f6743f9e8ddb132f47c894ada5ce5e7f3";
      flake = false;
    };
    source-refind-theme = {
      url = "github:zenos-n/zenos-refind-theme/159673a46343a66cc077876ba57ff4f28d3ba0a3";
      flake = false;
    };
    source-setup = {
      url = "github:zenos-n/zenos-setup/6de336c8c2249d43901d9ba46321238c6a18527a";
      flake = false;
    };
    source-shell-defaults = {
      url = "github:zenos-n/zenos-shell-defaults/0c7a421c02619dc78392163533a9bcda15334c98";
      flake = false;
    };
    source-oobe = {
      url = "github:zenos-n/zenos-oobe-mode-extension/228b597601273c0e0537913db4e2a04b24154c79";
      flake = false;
    };
    source-fastfetch-config = {
      url = "github:zenos-n/fastfetch-config/dd72d8c41882979c02dee36374151026977dfa75";
      flake = false;
    };
    source-zenfs = {
      url = "github:zenos-n/zenfs/a6c0513c08e7c5b666620bd0b8fd291b9f460e65";
      flake = false;
    };
    # Extracted package sources are published separately from the package catalog.
    # Until releases are available, use their latest published commits.
    source-vr-tools = {
      url = "github:zenos-n/zenos-vr/80dfa19f62fa821fe83de6dc3cac203bd7644474";
      flake = false;
    };
    source-alvr-compat = {
      url = "github:zenos-n/alvr-zenos-compat/4f24245e95fbe201fd3055be2b34da84e38ebdc2";
      flake = false;
    };
    source-haptics = { url = "github:zenos-n/haptics-plus-plus/cb8df54b96676ec7dbd35f073385a3077189e168"; flake = false; };
    source-zane-indicator = { url = "github:zenos-n/zenos-zane-indicator/1846242f7e6940119d2b19e57daf501274b020ad"; flake = false; };
    source-vision-indicator = { url = "github:zenos-n/zenos-vision-indicator/1421f18f791cc249d2bbe70d7e52fb2adc2c0947"; flake = false; };
    source-url-dispatcher = {
      url = "github:zenos-n/zen-url-dispatcher/cc2302319ca13c22a6bdb1dc1f2871013336f92e";
      flake = false;
    };
    source-blankbox = {
      url = "github:zenos-n/blankbox/9c5b260dff71436274064d4336b439279840dd46";
      flake = false;
    };
    source-blackbox.follows = "source-blankbox";
    source-gsr-packaging = {
      url = "github:rPlakama/gsr-ui-nix/757bf2877f6b94932e9aa80e3b7a4024a7e10d00";
      flake = false;
    };
    source-gsr-ui = {
      url = "git+https://repo.dec05eba.com/gpu-screen-recorder-ui?rev=e4d30d44230e3d0a9e1f6e90f17644933eee764d&submodules=1";
      flake = false;
    };
    source-gsr-notification = {
      url = "git+https://repo.dec05eba.com/gpu-screen-recorder-notification?rev=7cefb292ccd5a5b44828101ee0749cae2109ee3e&submodules=1";
      flake = false;
    };
    source-zenlink = {
      url = "github:zenos-n/zenlink-gnome/2bd07228f33248e6bc0ca3db2d39abe837b8ad55";
      flake = false;
    };
  };

  outputs =
    { self, nixpkgs, ... }@inputs:
    let
      systems = [ "x86_64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
      loader = import ./lib/loader.nix { inherit (nixpkgs) lib; };
      interface = import ./lib/interface.nix { inherit (nixpkgs) lib; };
      packageOutputs = import ./lib/package-outputs.nix { inherit (nixpkgs) lib; };
      dslBundleAdapter = import ./lib/dsl-bundle.nix { inherit (nixpkgs) lib; };
      zstrRuntime = import ./lib/zstr-runtime.nix { inherit (nixpkgs) lib; };
      mkDslArtifacts =
        system:
        let
          bootstrapPkgs = import nixpkgs {
            inherit system;
            config.allowUnfree = true;
          };
          zenDsl = bootstrapPkgs.callPackage ./lib/zen-dsl/package.nix {
            testSuite = builtins.path { path = ./tests/zen-dsl; name = "zen-dsl-tests"; };
            nixpkgsSrc = nixpkgs;
          };
          dslSource = builtins.path {
                  path = self;
                  name = "zenpkgs-dsl-source";
                  filter =
                    path: _:
                    path == toString self
                    ||
                      builtins.elem
                        (builtins.head (nixpkgs.lib.splitString "/" (nixpkgs.lib.removePrefix "${self}/" path)))
                        [
                          "structure.zstr"
                          "pkgs"
                          "modules"
                          "docs"
                        ];
                };
          compilerSource = builtins.path { path = ./lib/zen-dsl; name = "zen-dsl-compiler"; };
          artifactGenerator = builtins.hashString "sha256" (builtins.readFile ./flake.nix);
          generatedBundle =
            bootstrapPkgs.runCommand "zenpkgs-dsl-bundle"
              {
                enableParallelBuilding = true;
                nativeBuildInputs = [
                  zenDsl
                  bootstrapPkgs.python3
                ];
                src = dslSource;
                inherit compilerSource artifactGenerator;
              }
              ''
                mkdir -p "$out/interfaces" "$out/modules" "$out/builds"
                zen-dsl compile-tree \
                  --root "$src" \
                  --output "$out/bundle.json" \
                  --jobs "$NIX_BUILD_CORES" \
                  --no-cache \
                  --mode interface

                python3 - "$out/bundle.json" "$out" <<'PY'
                import json
                import os
                from pathlib import Path
                import sys

                bundle_path = Path(sys.argv[1])
                output_root = Path(sys.argv[2])
                with bundle_path.open(encoding="utf-8") as source_file:
                    compiled_bundle = json.load(source_file)

                def canonical_source(source):
                    raw_path = source.get("path")
                    kind = source.get("kind")
                    if not isinstance(raw_path, str):
                        raise ValueError("bundle source path must be a string")
                    relative = Path(raw_path)
                    if relative.is_absolute() or ".." in relative.parts or relative.as_posix() != raw_path:
                        raise ValueError(f"unsafe bundle source path: {raw_path}")
                    if kind == "zstr":
                        if raw_path != "structure.zstr":
                            raise ValueError(f"structure must be repository-root structure.zstr: {raw_path}")
                        return
                    roots = {"zpkg": ("pkgs", ".zpkg", "package"), "zmdl": ("modules", ".zmdl", "module")}
                    if kind not in roots:
                        raise ValueError(f"unsupported repository DSL source: {raw_path}")
                    root, suffix, reserved_leaf = roots[kind]
                    if len(relative.parts) < 2 or relative.parts[0] != root or relative.suffix != suffix:
                        raise ValueError(f"noncanonical {kind} source location: {raw_path}")
                    if relative.stem == reserved_leaf:
                        raise ValueError(f"reserved {kind} leaf name: {raw_path}")

                (output_root / "manifest.json").write_text(json.dumps({
                    "version": 1,
                    "dslSource": os.environ["src"],
                    "compilerSource": os.environ["compilerSource"],
                    "artifactGenerator": os.environ["artifactGenerator"],
                }), encoding="utf-8")
                destinations = set()
                index = {
                    "bundleVersion": compiled_bundle["bundleVersion"],
                    "sources": [{"path": item["path"], "kind": item["kind"]} for item in compiled_bundle["sources"]],
                    "structure": {key: compiled_bundle["structure"][key] for key in ("present", "mounts")},
                }
                (output_root / "package-index.json").write_text(json.dumps(index), encoding="utf-8")

                for source in compiled_bundle["sources"]:
                    canonical_source(source)
                    if source["kind"] not in {"zpkg", "zmdl"}:
                        continue
                    relative = Path(source["path"])
                    compiled = source.get("compiledNix")
                    if not isinstance(compiled, str) or not compiled:
                        raise ValueError(f"missing compiled Nix for bundle source: {source['path']}")
                    artifacts = [("interfaces" if source["kind"] == "zpkg" else "modules", compiled)]
                    if source["kind"] == "zpkg":
                        build = source.get("buildNix")
                        if not isinstance(build, str) or not build:
                            raise ValueError(f"missing executable package provider: {source['path']}")
                        artifacts.append(("builds", build))
                    for subtree, code in artifacts:
                        destination = output_root / subtree / f"{source['path']}.nix"
                        if destination in destinations:
                            raise ValueError(f"duplicate compiled module destination: {destination}")
                        destinations.add(destination)
                        destination.parent.mkdir(parents=True, exist_ok=True)
                        destination.write_text(code, encoding="utf-8")
                PY
              '';
          precompiled = self + "/.compiled";
          manifest = if builtins.pathExists (precompiled + "/manifest.json") then
            builtins.tryEval (builtins.fromJSON (builtins.readFile (precompiled + "/manifest.json")))
          else { success = false; value = null; };
          usePrecompiled = manifest.success && builtins.isAttrs manifest.value
            && (manifest.value.version or null) == 1
            && (manifest.value.dslSource or null) == toString dslSource
            && (manifest.value.compilerSource or null) == toString compilerSource
            && (manifest.value.artifactGenerator or null) == artifactGenerator;
          bundle = if usePrecompiled then precompiled else generatedBundle;
          runtimeBundle = if usePrecompiled then
            bootstrapPkgs.runCommand "zenpkgs-runtime-bundle.json" { inherit dslSource; } ''
              gzip -dc ${precompiled}/bundle.json.gz > "$out"
            ''
          else "${bundle}/bundle.json";
          bundleJSON =
            if builtins.pathExists (self + "/structure.zstr") then
              import ./lib/read-dsl-bundle.nix runtimeBundle
            else
              {
                bundleVersion = "zenlang.bundle/2";
                sources = [ ];
                modules = [ ];
                structure = {
                  present = false;
                  mounts = [ ];
                  nodes = [ ];
                };
              };
          packageIndex = if builtins.pathExists (self + "/structure.zstr") then
            builtins.fromJSON (builtins.readFile "${bundle}/package-index.json")
          else bundleJSON;
          registry = dslBundleAdapter.registryFromBundle {
            bundle = packageIndex;
            bundlePath = bundle;
          };
          candidates = dslBundleAdapter.modulesFromBundle {
            bundle = bundleJSON;
            bundlePath = bundle;
          };
        in
        {
          inherit
            bootstrapPkgs
            bundle
            bundleJSON
            packageIndex
            candidates
            registry
            zenDsl
            ;
        };
      # Registry compilation is bootstrapped from nixpkgs without the ZenPkgs
      # overlay, so the overlay cannot depend on itself.
      dslArtifacts = forAllSystems mkDslArtifacts;
      registryFor = system: dslArtifacts.${system}.registry;
      registry = registryFor (builtins.head systems);
      legacyOptionModule =
        { config, lib, ... }:
        {
          options.zenos.legacy = lib.mkOption {
            type = lib.types.lazyAttrsOf lib.types.raw;
            readOnly = true;
            default = removeAttrs config [ "zenos" ];
            description = "Lazy mirror of the NixOS root excluding zenos";
          };
        };
      brandingModule =
        {
          config,
          lib,
          pkgs,
          ...
        }:
        let
          release = config.zenos.system.release;
        in
        {
          options.zenos.system.release = {
            version = lib.mkOption {
              type = lib.types.strMatching "^[0-9]+\\.[0-9]+\\.[0-9]+N$";
              default = "1.0.0N";
              description = "ZenOS release version before channel and revision suffixes.";
            };
            channel = lib.mkOption {
              type = lib.types.enum [
                "beta"
                "stable"
              ];
              default = "beta";
              description = "ZenOS release channel.";
            };
            revision = lib.mkOption {
              type = lib.types.nullOr lib.types.str;
              default = null;
              description = "Short source revision included in development release names.";
            };
            stateVersion = lib.mkOption {
              type = lib.types.enum [ "1.0.0" ];
              default = "1.0.0";
              description = "ZenOS compatibility version used by persistent system state.";
            };
            full = lib.mkOption {
              type = lib.types.str;
              readOnly = true;
              default =
                if release.channel == "beta" then
                  "${release.version}b (${if release.revision == null then "unknown" else release.revision})"
                else
                  release.version;
              description = "Complete user-facing ZenOS release string.";
            };
          };

          config = {
            zenos.system.branding = {
              distroId = lib.mkDefault "zenos";
              distroName = lib.mkDefault "ZenOS";
            };

            system.nixos = {
              vendorId = lib.mkDefault "zenos";
              vendorName = lib.mkDefault "ZenOS";
              extraOSReleaseArgs = {
                ANSI_COLOR = "0;38;2;197;50;255";
                DOCUMENTATION_URL = "https://zenos.neg-zero.com";
                HOME_URL = "https://zenos.neg-zero.com";
                LOGO = "zenos";
                PRETTY_NAME = "ZenOS ${release.full}";
                SUPPORT_URL = "https://zenos.neg-zero.com";
                VENDOR_URL = "https://neg-zero.com";
                VERSION = release.full;
                VERSION_ID = release.version;
              };
            };
            system.stateVersion =
              {
                "1.0.0" = "26.05";
              }
              .${release.stateVersion};

            environment = {
              etc."machine-info".text = lib.mkDefault ''
                PRETTY_HOSTNAME="${config.networking.hostName}"
              '';
              shellAliases = {
                ll = "eza --long --all --group-directories-first --icons=auto";
                ls = "eza --group-directories-first --icons=auto";
                tree = "eza --tree --group-directories-first --icons=auto";
              };
              systemPackages = [
                pkgs.zenos.byCategories.apps.system.eza
                pkgs.zenos.byCategories.theming.icons.zenos-icons
              ];
            };

            fonts = {
              packages = [
                pkgs.zenos.byCategories.apps.fonts.atkinson-hyperlegible
                pkgs.zenos.byCategories.apps.fonts.atkinson-hyperlegible-mono
                pkgs.zenos.byCategories.apps.fonts.inter
                pkgs.zenos.byCategories.theming.fonts.zero.mono
                pkgs.zenos.byCategories.theming.fonts.zero.regular
              ];
              fontconfig.defaultFonts = {
                monospace = [ "AtkynsonMono NF" ];
                sansSerif = [ "Atkinson Hyperlegible" ];
              };
            };

            boot = {
              initrd.verbose = lib.mkDefault false;
              kernelParams = lib.mkAfter [
                "quiet"
                "splash"
                "loglevel=3"
                "rd.systemd.show_status=auto"
                "rd.udev.log_level=3"
              ];
            };
          };
        };

      # Import Utils with Inputs Context
      utils = import ./lib/utils.nix {
        inherit (nixpkgs) lib;
        inherit inputs self;
      };
      dslLibrary = {
        inherit (utils) mkVersionString;
        mkWritableProgramConfig = import ./lib/program-config.nix { inherit (nixpkgs) lib; };
      };

      # --- Package Overlay ---
      zenOverlay =
        final: prev:
        let
          lib = prev.lib;
          registry = registryFor prev.stdenv.hostPlatform.system;
          compatLib = final.lib // {
            licenses = final.lib.licenses // utils.licenses;
            platforms = final.lib.platforms // utils.platforms;
            maintainers = final.lib.maintainers // (
              if builtins.pathExists ./lib/maintainers.nix then
                import ./lib/maintainers.nix { lib = final.lib; }
              else
                { }
            );
            zenUtils = utils;
          };
          mappedTree = interface.buildPackageTreeWith {
            pkgs = final;
            legacyPkgs = prev;
            inherit registry;
            packageArgs = {
              maintainers = import ./lib/maintainers.nix { inherit lib; };
              licenses = lib.licenses // utils.licenses;
            };
          };
        in
        # ZenPkgs owns one internal package namespace. User-facing package
        # references are prefixed by the zcfg compiler.
        {
          mutter = import ./lib/mutter-sdr-hdr-fix.nix {
            mutter = import ./lib/mutter-hdr-fix.nix {
              mutter = import ./lib/mutter-touch-fix.nix { inherit (prev) mutter fetchurl; };
              inherit (prev) fetchurl lib;
            };
            inherit (prev) fetchFromGitHub;
          };
          lib = prev.lib // {
            licenses = prev.lib.licenses // utils.licenses;
            # Package-specific flake sources belong to their owning ZPKG.
            getFlake = builtins.getFlake;
            platforms = prev.lib.platforms // utils.platforms;
            # Transitional recipes use the same final package set and custom
            # library as before; ZPKG wrappers now own their public identities.
            zenCompatPackage = recipe: final.callPackage recipe { lib = compatLib; };
            zenPrivateHomePackage = package: command: token: final.callPackage ./lib/private-home-package.nix {
              inherit package command token;
              zenfs = final.zenos.byCategories.system.zenfs;
            };
            zenPackageSources = {
              monogram = inputs.source-monogram.outPath;
              keyslot = inputs.source-keyslot.outPath;
              keyslotExtension = inputs.source-keyslot-extension.outPath;
              nzportable = inputs.source-nzportable.outPath;
              galeria = inputs.source-galeria.outPath;
              galeriaExtension = inputs.source-galeria-extension.outPath;
              rebuild = inputs.source-rebuild.outPath;
              zenfs = inputs.source-zenfs.outPath;
              fastfetchConfig = inputs.source-fastfetch-config.outPath;
              compatRecipes = {
                "desktops/gnome/extensions/forge" = ./lib/compat/package-recipes/desktops/gnome/extensions/forge/package.nix;
                "desktops/gnome/extensions/zenlink-indicator" = ./lib/compat/package-recipes/desktops/gnome/extensions/zenlink-indicator/package.nix;
                "desktops/gnome/tweaks/zero-gnome-clock" = ./lib/compat/package-recipes/desktops/gnome/tweaks/zero-gnome-clock/package.nix;
                "system/zenboot" = ./lib/compat/package-recipes/system/zenboot/package.nix;
                "system/zenclean" = ./lib/compat/package-recipes/system/zenclean/package.nix;
                "system/zenlink" = ./lib/compat/package-recipes/system/zenlink/package.nix;
                "theming/icons/zenos-icons" = ./lib/compat/package-recipes/theming/icons/zenos-icons/package.nix;
                "theming/system/fastfetch" = ./lib/compat/package-recipes/theming/system/fastfetch/package.nix;
                "theming/wallpapers/destination-2" = ./lib/compat/package-recipes/theming/wallpapers/destination-2/package.nix;
              };
              emulatorsNixpkgs = inputs.nixpkgs-emulators.outPath;
              popcornNixpkgs = inputs.nixpkgs-popcorn.outPath;
              # Packages may redirect to this upstream channel without maintaining
              # a second recipe or applying binary modifications.
              unstablePackages = import inputs.nixpkgs-unstable {
                system = final.stdenv.hostPlatform.system;
                config.allowUnfree = true;
              };
              codexPackages = import inputs.nixpkgs-codex {
                system = final.stdenv.hostPlatform.system;
                config.allowUnfree = true;
              };
              setup = inputs.source-setup.outPath;
              vrTools = inputs.source-vr-tools.outPath;
              alvrCompat = inputs.source-alvr-compat.outPath;
              haptics = inputs.source-haptics.outPath;
              zaneIndicator = inputs.source-zane-indicator.outPath;
              visionIndicator = inputs.source-vision-indicator.outPath;
              urlDispatcher = inputs.source-url-dispatcher.outPath;
              blankbox = inputs.source-blankbox.outPath;
              gsrPackaging = inputs.source-gsr-packaging.outPath;
              gsrUi = inputs.source-gsr-ui.outPath;
              gsrNotification = inputs.source-gsr-notification.outPath;
              zenlink = inputs.source-zenlink.outPath;
            };
          };
          zenos =
            if zstrRuntime.packageExposure dslArtifacts.${prev.stdenv.hostPlatform.system}.packageIndex then
              mappedTree // { legacy = prev; }
            else
              { };
        };

    in
    {
      # Removed 'inherit inputs;' to silence "unknown flake output" warning
      overlays.default = zenOverlay;

      lib = {
        loader = loader;
        utils = utils;
        dslRegistryFor = registryFor;
        dslBundleFor = system: dslArtifacts.${system}.bundleJSON;
        inherit zstrRuntime dslLibrary;
        inherit
          dslBundleAdapter
          interface
          registry
          ;
      };

      # --- NixOS Modules ---
      nixosModules =
        let
          zenosTree = loader.generateTree ./lib/compat/modules;
          legacyTree = loader.generateTree ./lib/compat/legacy/modules;

          # Transitional user-action backend implementations. These are part of
          # the unified ZenOS module graph, not a separate public module tree.
          zenUserBackendTree = loader.generateTree ./lib/compat/user-modules;
          zenUserBackendList = nixpkgs.lib.collect builtins.isPath zenUserBackendTree;

          coreModules = nixpkgs.lib.collect builtins.isPath zenosTree.core;
          gnomeBaseModule = zenosTree.desktops.gnome.base."module.nix";
          transitionalSystemModules = [
            ./lib/gnome-cursor.nix
            ./lib/compat/system-modules/installed-base.nix
            ./lib/compat/system-modules/disks.nix
            ./lib/compat/system-modules/oobe.nix
            ./lib/compat/system-modules/webapps.nix
          ];
        in
        {
          zenos = zenosTree;
          legacy = legacyTree;
          masterful-gestures = inputs.masterful-gestures.nixosModules.default;
          installed-base = {
            imports = [ ./lib/compat/system-modules/installed-base.nix ];
            nix.registry.zenpkgs.flake = self;
          };
          disks = ./lib/compat/system-modules/disks.nix;
          oobe = ./lib/compat/system-modules/oobe.nix;
          webapps = {
            imports = [
              inputs.home-manager.nixosModules.home-manager
              ./lib/compat/system-modules/webapps.nix
            ];
          };
          # Popcorn remains disabled pending a complete module.
          compatibility-interface = {
            imports = [
              legacyOptionModule
              brandingModule
            ];
          };

          compatibility-default = {
            _module.args.zenUserModules = zenUserBackendList;
            nix.registry.zenpkgs.flake = self;

            imports = [
              inputs.home-manager.nixosModules.home-manager
              inputs.disko.nixosModules.disko
              legacyOptionModule
              brandingModule
            ]
            ++ coreModules
            ++ [ gnomeBaseModule ]
            ++ transitionalSystemModules
            ++ [ (inputs.source-zenlink.outPath + "/nix/devices.nix") ];
          };
          interface = self.nixosModules.default;
          default = {
            _module.args.zenpkgsRevision = if builtins.pathExists (self + "/.zenpkgs-revision") then
              nixpkgs.lib.removeSuffix "\n" (builtins.readFile (self + "/.zenpkgs-revision"))
            else self.shortRev or self.dirtyShortRev or "unknown";
            imports = [
              (inputs.source-zenlink.outPath + "/nix/devices.nix")
              ./lib/compat/system-modules/installed-runtime.nix
              ./lib/boot-progress.nix
              ./lib/nix-monitor.nix
              ./lib/compat/gnome-desktop-defaults.nix
              ./lib/gnome-cursor.nix
              ./lib/compat/system-modules/oobe-runtime.nix
              inputs.home-manager.nixosModules.home-manager
              inputs.nix-flatpak.nixosModules.nix-flatpak
              inputs.masterful-gestures.nixosModules.default
              inputs.disko.nixosModules.disko
              (zstrRuntime.moduleFromBundle {
                bundle = dslArtifacts.${builtins.head systems}.bundleJSON;
                emitMetadataWarnings = false;
                extraLib = dslLibrary;
              })
            ];
            nixpkgs.overlays = [ self.overlays.default ];
            home-manager.sharedModules = [
              inputs.nix-flatpak.homeManagerModules.nix-flatpak
              ({ lib, ... }: { services.flatpak.enable = lib.mkDefault false; })
              inputs.nixcord.homeModules.nixcord
              inputs.nixpwamaker.homeManagerModules.pwamaker
              ({ lib, pkgs, ... }: {
                programs.pwamaker.gnosisPackage = lib.mkDefault pkgs.zenos.byCategories.apps.browsers.gnosis;
              })
            ];
          };
        }
        // zenosTree;

      # --- Packages ---
      packages = forAllSystems (
        system:
        let
          dsl = dslArtifacts.${system};
          registry = dsl.registry;
          pkgs = import nixpkgs {
            inherit system;
            overlays = [ self.overlays.default ];
            config.allowUnfree = true;
          };

        in
        if !zstrRuntime.packageExposure dsl.packageIndex then
          { }
        else
          packageOutputs.flatten {
            inherit registry;
            tree = pkgs.zenos;
            reserved = {
              dsl-bundle = dsl.bundle;
              registry-docs = pkgs.writeText "zenpkgs-registry.json" (
                builtins.toJSON (interface.registryDocs registry)
              );
              zen-dsl = dsl.zenDsl;
              zenos-rebuild = pkgs.zenos.byCategories.apps.system.zenos.zenos-rebuild;
            };
          }
      );

      legacyPackages = forAllSystems (
        system:
        let
          pkgs = import nixpkgs {
            inherit system;
            overlays = [ self.overlays.default ];
            config.allowUnfree = true;
          };
        in
        if !zstrRuntime.packageExposure dslArtifacts.${system}.packageIndex then
          { }
        else
          (builtins.removeAttrs pkgs.zenos [ "byCategories" "legacy" ])
          // pkgs.zenos.byCategories
          // {
            legacy = pkgs.zenos.legacy // {
              nvim = pkgs.zenos.legacy.neovim;
            };
          }
      );

      checks = forAllSystems (
        system:
        let
          dsl = dslArtifacts.${system};
          registry = dsl.registry;
          pkgs = import nixpkgs {
            inherit system;
            overlays = [ self.overlays.default ];
            config.allowUnfree = true;
          };
          legacyConfig = nixpkgs.lib.nixosSystem {
            inherit system;
            modules = [
              self.nixosModules.compatibility-interface
              {
                zenos.system.release.stateVersion = "1.0.0";
                zenos.legacy.users.users.contract.isNormalUser = true;
              }
            ];
          };
          gnomeBaseConfig = nixpkgs.lib.nixosSystem {
            inherit system;
            modules = [
              self.nixosModules.desktops.gnome.base."module.nix"
              {
                nixpkgs = {
                  overlays = [ self.overlays.default ];
                  config.allowUnfree = true;
                };
                system.stateVersion = "26.05";
                zenos.desktops.gnome = {
                  enable = true;
                  extensionPackages = [ pkgs.zenos.byCategories.desktops.gnome.extensions.forge ];
                  extensionUuids = [ "forge@jmmaranan.com" ];
                };
              }
            ];
          };
          installedSystemChecks = import ./tests/installed-system-modules.nix {
            inherit nixpkgs pkgs system;
            interfaceModule = self.nixosModules.compatibility-interface;
            installedBaseModule = self.nixosModules.installed-base;
            oobeModule = self.nixosModules.oobe;
            webappsModule = self.nixosModules.webapps;
          };
          registryChecks = import ./tests/package-registry.nix {
            expectedRegistry = builtins.fromJSON (builtins.readFile ./tests/fixtures/package-registry.json);
            publicPackages = self.packages.${system};
            inherit interface pkgs registry;
            inherit (nixpkgs) lib;
          };
          dslModuleContract = import ./tests/dsl-module-parity.nix {
            inherit pkgs;
            inherit (dsl) candidates;
          };
          migrationPolicies = import ./tests/migration-options.nix {
            inherit nixpkgs;
            zenosModule = self.nixosModules.default;
          };
        in
        {
          flake-inputs = dsl.bootstrapPkgs.writeText "zenpkgs-flake-inputs.json" (
            builtins.toJSON (import ./tests/flake-inputs.nix)
          );
          compact-registry =
            assert interface.registryDocs dsl.registry == interface.registryDocs (dslBundleAdapter.registryFromBundle {
              bundle = dsl.bundleJSON;
              bundlePath = dsl.bundle;
            });
            pkgs.runCommand "compact-registry-equivalence" { } "touch $out";
          migration-options =
            assert nixpkgs.lib.all (value: value) (builtins.attrValues migrationPolicies);
            pkgs.writeText "zenos-migration-options" (builtins.toJSON migrationPolicies);
          migration-packages = import ./tests/migration-packages.nix { inherit pkgs registry; };
          mutter-touch = import ./tests/mutter-touch.nix { inherit pkgs; };
          mutter-hdr = import ./tests/mutter-hdr.nix { inherit pkgs; };
          mutter-sdr-hdr = import ./tests/mutter-sdr-hdr.nix { inherit pkgs; };
          gnome-cursor = pkgs.runCommand "zenos-gnome-cursor-check" {
            nativeBuildInputs = [ pkgs.python3 ];
          } ''
            ZENOS_CURSOR_HELPER=${./lib/gnome-cursor.py} PYTHONDONTWRITEBYTECODE=1 python3 ${./tests/test-gnome-cursor.py}
            touch "$out"
          '';
          nzportable = import ./tests/nzportable.nix { inherit pkgs; };
          steam-gamescope = import ./tests/steam-gamescope.nix { inherit pkgs; };
          millennium = import ./tests/millennium.nix { inherit nixpkgs; zenosModule = self.nixosModules.default; };
          vencord = import ./tests/vencord.nix { inherit pkgs; };
          application-program-options = import ./tests/application-program-options.nix {
            pkgs = dsl.bootstrapPkgs;
            sourceRoot = self;
          };
          boot-build-progress-defaults =
            let
              make = settings: (nixpkgs.lib.nixosSystem {
                inherit system;
                modules = [ self.nixosModules.default { zenos.system = settings; } ];
              }).config;
              defaults = make { };
              optedOut = make { boot.verbose.enable = false; nix.monitor.enable = false; };
              baselineOff = make { installed-base.enable = false; };
            in
            assert defaults.zenos.system.boot.verbose.enable;
            assert defaults.services.bootvine.enable;
            assert defaults.programs.zenosNixMonitor.enable;
            assert !optedOut.services.bootvine.enable;
            assert !optedOut.programs.zenosNixMonitor.enable;
            assert !baselineOff.zenos.system.boot.verbose.enable;
            assert !baselineOff.zenos.system.nix.monitor.enable;
            pkgs.writeText "zenpkgs-boot-build-progress-defaults" "passed";
          gnome-desktop-defaults = import ./tests/gnome-desktop-defaults.nix {
            inherit pkgs nixpkgs;
            zenosModule = self.nixosModules.default;
          };
          forge-recorder-vm = import ./tests/forge-recorder-vm.nix {
            inherit pkgs;
            zenosModule = self.nixosModules.default;
          };
          dash-stacks-vm = import ./tests/dash-stacks-vm.nix {
            inherit pkgs;
            zenosModule = self.nixosModules.default;
          };
          nixpwamaker = import (inputs.nixpwamaker.outPath + "/tests") {
            inherit pkgs;
            homeManager = inputs.home-manager;
          };
          gnome-workspace-indicator-vm = import ./tests/gnome-workspace-indicator-vm.nix {
            inherit pkgs;
            zenosModule = self.nixosModules.default;
          };
          gdm-branding-vm = import ./tests/gdm-branding-vm.nix {
            inherit pkgs;
            zenosModule = self.nixosModules.default;
          };
          gdm-branding = import ./tests/gdm-branding.nix {
            inherit pkgs nixpkgs;
            zenosModule = self.nixosModules.default;
          };
          boot-progress-vm = import ./tests/boot-progress.nix { inherit pkgs; };
          boot-build-progress-options = pkgs.runCommand "zenpkgs-boot-build-progress-options" {
            nativeBuildInputs = [ pkgs.python3 pkgs.nix ];
          } ''
            export PYTHONDONTWRITEBYTECODE=1 NIX_REMOTE=dummy://
            python ${self}/tests/check-boot-build-progress.py --nixpkgs ${pkgs.path}
            touch "$out"
          '';
          app-library-module = dsl.bootstrapPkgs.runCommand "zenpkgs-app-library-module" {
            nativeBuildInputs = [ dsl.bootstrapPkgs.python3 dsl.bootstrapPkgs.nix ];
          } ''
            export PYTHONDONTWRITEBYTECODE=1 NIX_REMOTE=dummy://
            python ${self}/tests/check-app-library.py --nixpkgs ${dsl.bootstrapPkgs.path}
            touch "$out"
          '';
          url-dispatcher-module = dsl.bootstrapPkgs.runCommand "zenpkgs-url-dispatcher-module" {
            nativeBuildInputs = [ dsl.bootstrapPkgs.python3 dsl.bootstrapPkgs.nix ];
          } ''
            export PYTHONDONTWRITEBYTECODE=1 NIX_REMOTE=dummy://
            python ${self}/tests/check-url-dispatcher.py \
              --nixpkgs ${dsl.bootstrapPkgs.path} --home-manager ${inputs.home-manager.outPath} \
              --dispatcher ${pkgs.zenos.com.neg-zero.URLDispatcher}/bin/zen-url-dispatcher
            touch "$out"
          '';
          tubefin-module = dsl.bootstrapPkgs.runCommand "zenpkgs-tubefin-module" {
            nativeBuildInputs = [ dsl.bootstrapPkgs.python3 dsl.bootstrapPkgs.nix ];
          } ''
            export PYTHONDONTWRITEBYTECODE=1 NIX_REMOTE=dummy://
            python ${self}/tests/check-tubefin.py --nixpkgs ${dsl.bootstrapPkgs.path}
            touch "$out"
          '';
          blankbox-module = import ./tests/blankbox-check.nix {
            pkgs = dsl.bootstrapPkgs;
            sourceRoot = self;
            homeManager = inputs.home-manager.outPath;
          };
          private-home-package = import ./tests/private-home-package.nix { inherit pkgs; };
          home-leak-wrappers = pkgs.runCommand "zenpkgs-home-leak-wrappers" {
            nativeBuildInputs = [ pkgs.python3 ];
          } ''
            python ${./tests/check-home-leak-wrappers.py} \
              ${pkgs.zenos.byCategories.apps.development.android-tools}/bin/adb \
              ${pkgs.zenos.byCategories.apps.video.gpu-screen-recorder}/bin/gpu-screen-recorder
            touch "$out"
          '';
          gpu-screen-recorder-module =
            assert import ./tests/gpu-screen-recorder.nix { inherit nixpkgs; zenosModule = self.nixosModules.default; };
            pkgs.writeText "gpu-screen-recorder-module-check" "passed";
          zenlink-integration =
            assert import ./tests/zenlink-system.nix {
              inherit nixpkgs;
              zenosModule = self.nixosModules.default;
            };
            import ./tests/zenlink-check.nix {
              pkgs = dsl.bootstrapPkgs;
              sourceRoot = self;
              zenlinkSource = inputs.source-zenlink.outPath;
              package = pkgs.zenos.byCategories.system.zenlink;
              indicator = pkgs.zenos.byCategories.desktops.gnome.extensions.zenlink-indicator;
            };
          migration-options-vm = import ./tests/migration-options-vm.nix {
            pkgs = dsl.bootstrapPkgs;
            codexVersion = pkgs.zenos.byCategories.apps.ai.codex.version;
            zenosModule = self.nixosModules.default;
            policies = migrationPolicies;
            vrSupervisorSource = inputs.source-vr-tools.outPath + "/src/vr-overlay-supervisor.sh";
          };
          user-options-vm = import ./tests/user-options-vm.nix {
            pkgs = dsl.bootstrapPkgs;
            zenosModule = self.nixosModules.default;
            inherit (dsl) zenDsl;
            homeManagerPath = inputs.home-manager.outPath;
          };
          desktop-options-vm = import ./tests/desktop-options-vm.nix {
            pkgs = dsl.bootstrapPkgs;
            zenosModule = self.nixosModules.default;
            inherit (dsl) zenDsl;
          };
          codex-cli-vm = import ./tests/codex-cli-vm.nix {
            inherit pkgs;
            zenosModule = self.nixosModules.default;
          };
          codex-desktop-vm = import ./tests/codex-desktop-vm.nix {
            inherit pkgs;
            zenosModule = self.nixosModules.default;
          };
          package-catalog-vm = import ./tests/package-catalog-vm.nix {
            pkgs = dsl.bootstrapPkgs;
            zenosModule = self.nixosModules.default;
            inherit (dsl) zenDsl;
            sourceRoot = builtins.path {
              path = self;
              name = "zenpkgs-catalog-source";
              filter = path: _:
                path == toString self || builtins.elem
                  (builtins.head (nixpkgs.lib.splitString "/" (nixpkgs.lib.removePrefix "${self}/" path)))
                  [ "structure.zstr" "pkgs" "modules" "docs" ];
            };
          };
          interface = interface.mkCheck {
            inherit pkgs registry;
            name = "zenpkgs-interface-check";
          };
          legacy-interface =
            assert legacyConfig.config.users.users.contract.isNormalUser;
            assert legacyConfig.config.system.stateVersion == "26.05";
            assert pkgs.zenos.legacy.firefox.outPath == pkgs.firefox.outPath;
            assert !(pkgs ? legacy);
            pkgs.runCommand "zenpkgs-legacy-interface-check" { } "touch $out";
          legacy-packages =
            assert self.legacyPackages.${system}.legacy.nvim.outPath == pkgs.neovim.outPath;
            pkgs.runCommand "zenpkgs-legacy-packages-check" { } "touch $out";
          gnome-base =
            assert builtins.elem pkgs.zenos.byCategories.desktops.gnome.extensions.forge
              gnomeBaseConfig.config.environment.systemPackages;
            assert gnomeBaseConfig.config.programs.dconf.profiles.user.databases != [ ];
            assert
              (builtins.head gnomeBaseConfig.config.programs.dconf.profiles.user.databases)
              .settings."org/gnome/shell".enabled-extensions == [ "forge@jmmaranan.com" ];
            pkgs.runCommand "zenpkgs-gnome-base-check" { } "touch $out";
          source-policy = pkgs.runCommand "zenpkgs-source-policy-check" { src = self; } ''
            required='AGENTS.md LICENSE docs flake.lock flake.nix lib modules pkgs readme.md scripts structure.zstr tests'
            allowed="$required .git .gitignore .github .vscode"
            for name in AGENTS.md LICENSE flake.lock flake.nix readme.md structure.zstr; do
              if [ ! -f "$src/$name" ] || [ -L "$src/$name" ]; then
                echo "required ZenPkgs root file is missing or invalid: $name" >&2
                exit 1
              fi
            done
            for name in docs lib modules pkgs scripts tests; do
              if [ ! -d "$src/$name" ] || [ -L "$src/$name" ]; then
                echo "required ZenPkgs root directory is missing or invalid: $name" >&2
                exit 1
              fi
            done
            if [ -e "$src/.gitignore" ] && { [ ! -f "$src/.gitignore" ] || [ -L "$src/.gitignore" ]; }; then
              echo "ZenPkgs .gitignore must be a regular file" >&2
              exit 1
            fi
            for name in .git .github .vscode; do
              if [ -e "$src/$name" ] && { [ ! -d "$src/$name" ] || [ -L "$src/$name" ]; }; then
                echo "ZenPkgs $name must be a directory" >&2
                exit 1
              fi
            done

            for entry in "$src"/* "$src"/.[!.]* "$src"/..?*; do
              [ -e "$entry" ] || [ -L "$entry" ] || continue
              name="''${entry##*/}"
              case " $allowed " in
                *" $name "*) ;;
                *) echo "forbidden ZenPkgs root entry: $name" >&2; exit 1 ;;
              esac
              if [ -L "$entry" ]; then
                echo "symlinked ZenPkgs root entry is forbidden: $name" >&2
                exit 1
              fi
            done

            invalid_package="$(${pkgs.findutils}/bin/find "$src/pkgs" \
              \( -type l -o -type f ! -name '*.zpkg' \) -print -quit)"
            if [ -n "$invalid_package" ]; then
              echo "only ZPKG files are allowed in pkgs/: $invalid_package" >&2
              exit 1
            fi
            invalid_module="$(${pkgs.findutils}/bin/find "$src/modules" \
              \( -type l -o -type f ! -name '*.zmdl' \) -print -quit)"
            if [ -n "$invalid_module" ]; then
              echo "only ZMDL files are allowed in modules/: $invalid_module" >&2
              exit 1
            fi

            touch "$out"
          '';
          installed-base = installedSystemChecks.installed-base;
          oobe = installedSystemChecks.oobe;
          oobe-gnome = import ./tests/oobe-gnome.nix {
            inherit nixpkgs pkgs;
            module = self.nixosModules.default;
          };
          webapps = installedSystemChecks.webapps;
          dsl-module-contract = dslModuleContract;
          zen-dsl = dsl.zenDsl;
          dsl-bundle-context = import ./tests/zen-dsl/bundle-context.nix {
            inherit (dsl) bootstrapPkgs;
          };
          version-format = dsl.bootstrapPkgs.writeText "zenos-version-format.json" (
            builtins.toJSON (import ./tests/version-format.nix { inherit (nixpkgs) lib; })
          );
          package-output-collisions = dsl.bootstrapPkgs.writeText "package-output-collisions.json" (
            builtins.toJSON (import ./tests/package-output-collisions.nix { inherit (nixpkgs) lib; })
          );
          zstr-mounting = import ./tests/mounting/check.nix {
            inherit (dsl) bootstrapPkgs;
            inherit nixpkgs;
            home-manager = inputs.home-manager;
          };
          search-index = import ./tests/search/check.nix {
            inherit (dsl) bootstrapPkgs;
            inherit nixpkgs;
            home-manager = inputs.home-manager;
          };
          zstr-production = dsl.bootstrapPkgs.writeText "zstr-production-acceptance.json" (
            # Evaluate the complete derivations, without building their closures
            # merely because their store paths occur in the acceptance report.
            builtins.unsafeDiscardStringContext (
              builtins.toJSON (
                import ./tests/mounting/production.nix {
                  inherit self nixpkgs system;
                }
              )
            )
          );
          dsl-vm = import ./tests/zen-dsl/vm.nix {
            inherit pkgs;
            zenDsl = dsl.zenDsl;
          };
        }
        // registryChecks
      );
    };
}
