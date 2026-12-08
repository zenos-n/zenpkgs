{
  fetchFromGitHub,
  gettext,
  git,
  glib,
  gnumake,
  gjs,
  lib,
  stdenvNoCC,
}:

stdenvNoCC.mkDerivation {
  pname = "forge";
  version = "0-unstable-2026-12-08";

  src = fetchFromGitHub {
    owner = "zenos-n";
    repo = "forge";
    rev = "8865759c245360a1735a4c0bf0071928d5c0358f";
    hash = "sha256-Sr9Yj7fL6OoOCesqSopNYj4GVWzeeigssKG56cYLd8w=";
  };

  nativeBuildInputs = [
    gettext
    git
    glib
    gnumake
    gjs
  ];

  postPatch = ''
    substituteInPlace lib/shared/theme.js \
      --replace-fail 'this.configMgr.stylesheetFileName + ".bak"' 'configCss.get_path() + ".bak"' \
      --replace-fail 'Gio.FileCopyFlags.OVERWRITE, null, null' '(Gio.FileCopyFlags.OVERWRITE | Gio.FileCopyFlags.TARGET_DEFAULT_PERMS), null, null'
  '';

  doCheck = true;
  checkPhase = ''
    runHook preCheck
    gjs -m tests/window-tracking.js
    gjs -m tests/window-lifecycle.js
    runHook postCheck
  '';

  buildPhase = ''
    runHook preBuild
    make build
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    install -d "$out/share/gnome-shell/extensions/forge@jmmaranan.com"
    cp -r temp/. "$out/share/gnome-shell/extensions/forge@jmmaranan.com/"
    runHook postInstall
  '';

  passthru.extensionUuid = "forge@jmmaranan.com";

  meta = {
    description = "Forge tiling window manager extension built from GNOME 50-compatible upstream";
    homepage = "https://github.com/forge-ext/forge";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.linux;
  };
}
