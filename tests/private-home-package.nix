{ pkgs }:
let
  application = pkgs.runCommand "private-home-wrapper-fixture" {
    version = "1";
    meta = { };
  } ''
    mkdir -p "$out/bin" "$out/share/applications"
    printf '#!${pkgs.runtimeShell}\nprintf "raw\\n"\n' > "$out/bin/example"
    chmod +x "$out/bin/example"
    ln -s example "$out/bin/alias"
    printf '[Desktop Entry]\nType=Application\nName=Example\nExec=%s/bin/example %%U\n' "$out" > "$out/share/applications/example.desktop"
  '';
  zenfs = pkgs.writeShellScriptBin "zen-compat" ''
    test "$1" = run
    test "$2" = fixture-token
    test "$3" = --
    shift 3
    printf 'compat\n'
    exec "$@"
  '';
  wrapped = pkgs.callPackage ../lib/private-home-package.nix {
    package = application;
    command = "example";
    token = "fixture-token";
    inherit zenfs;
  };
in pkgs.runCommand "private-home-package-check" { } ''
  export HOME=$(mktemp -d /tmp/private-home-wrapper.XXXXXX)
  trap 'rm -rf "$HOME"' EXIT
  mkdir "$HOME/.private"
  test "$(${wrapped}/bin/example)" = $'compat\nraw'
  test "$(${wrapped}/bin/alias)" = $'compat\nraw'
  grep -Fx 'Exec=${wrapped}/bin/example %U' ${wrapped}/share/applications/example.desktop
  rmdir "$HOME/.private"
  test "$(${wrapped}/bin/example)" = raw
  touch "$out"
''
