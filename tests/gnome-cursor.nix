{ pkgs, nixpkgs }:
let
  configuration = (nixpkgs.lib.nixosSystem {
    system = pkgs.stdenv.hostPlatform.system;
    modules = [
      ../lib/gnome-cursor.nix
      { services.desktopManager.gnome.enable = true; system.stateVersion = "26.05"; }
    ];
  }).config;
  generator = configuration.environment.etc."systemd/user-environment-generators/25-zenos-cursor".source;
in
pkgs.runCommand "zenos-gnome-cursor-check" {
  nativeBuildInputs = [ pkgs.python3 pkgs.dbus ];
} ''
  ZENOS_CURSOR_HELPER=${../lib/gnome-cursor.py} PYTHONDONTWRITEBYTECODE=1 python3 ${./test-gnome-cursor.py}

  # Record GVFS activation attempts on a private bus instead of waiting for a timeout.
  export XDG_DATA_HOME="$TMPDIR/data" XDG_CONFIG_HOME="$TMPDIR/config" XDG_RUNTIME_DIR="$TMPDIR/runtime"
  mkdir -p "$XDG_DATA_HOME/dbus-1/services" "$XDG_CONFIG_HOME" "$XDG_RUNTIME_DIR"
  chmod 700 "$XDG_RUNTIME_DIR"
  cat > "$XDG_DATA_HOME/dbus-1/services/org.gtk.vfs.Daemon.service" <<EOF
  [D-BUS Service]
  Name=org.gtk.vfs.Daemon
  Exec=${pkgs.coreutils}/bin/touch $TMPDIR/gvfs-requested
  EOF
  export XDG_DATA_DIRS=${pkgs.dconf}/share DCONF_PROFILE="$TMPDIR/profile"
  echo user-db:user > "$DCONF_PROFILE"
  dbus-run-session --config-file=${pkgs.dbus}/share/dbus-1/session.conf -- ${pkgs.dconf}/bin/dconf load / <<EOF
  [org/gnome/desktop/interface]
  cursor-theme='Custom Cursor'
  cursor-size=36
  EOF
  export GIO_EXTRA_MODULES=${pkgs.gvfs}/lib/gio/modules:${pkgs.dconf.lib}/lib/gio/modules
  timeout 5 dbus-run-session --config-file=${pkgs.dbus}/share/dbus-1/session.conf -- ${generator} > cursor.env
  test ! -e "$TMPDIR/gvfs-requested"
  grep -Fx 'XCURSOR_THEME=Custom Cursor' cursor.env
  grep -Fx 'XCURSOR_SIZE=36' cursor.env
  grep -F "XCURSOR_PATH=$XDG_DATA_HOME/icons/zenos-cursors:$XDG_DATA_HOME/icons:" cursor.env
  test "$(wc -l < cursor.env)" -eq 3
  touch "$out"
''
