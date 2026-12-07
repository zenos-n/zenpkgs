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
  version = "0-unstable-2026-12-07";

  src = fetchFromGitHub {
    owner = "zenos-n";
    repo = "forge";
    rev = "1dbe6f72b6fe21f76ea1fe5839a6ddfc4b1188c5";
    hash = "sha256-46e7oQNhvtrgxxAYfKe6F6zpn4zAZkd0PkXBxgDtfqo=";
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
