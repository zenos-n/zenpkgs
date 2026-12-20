{ pkgs, zenosModule }:
let
  # Different colours distinguish the folder thumbnail from the saved canvas.
  document = pkgs.runCommand "krita-fixture.kra" {
    nativeBuildInputs = [ pkgs.imagemagick pkgs.python3 ];
  } ''
    magick -size 128x84 xc:blue preview.png
    magick -size 640x420 xc:red mergedimage.png
    python3 - "$out" <<'PY'
    import sys, zipfile
    with zipfile.ZipFile(sys.argv[1], "w") as archive:
        archive.writestr("mimetype", "application/x-krita")
        archive.write("preview.png")
        archive.write("mergedimage.png")
    PY
  '';
in pkgs.testers.runNixOSTest {
  name = "zenos-gnome-krita";
  node.pkgsReadOnly = false;
  nodes.machine = {
    imports = [ zenosModule ];
    nixpkgs.config.allowUnfree = true;
    zenos.system.installed-base.enable = false;
    zenos.desktops.gnome = { enable = true; extraPackages.enable = false; };
    services.displayManager.autoLogin = { enable = true; user = "alice"; };
    users.users.alice = { isNormalUser = true; uid = 1000; };
    virtualisation = { graphics = true; memorySize = 4096; };
    system.stateVersion = "26.11";
  };
  testScript = ''
    import hashlib
    from datetime import timedelta
    machine.start()
    machine.wait_for_unit("display-manager.service")
    machine.wait_until_succeeds("systemctl --user -M alice@.host is-active graphical-session.target", timeout=120)
    user = "su - alice -c 'XDG_RUNTIME_DIR=/run/user/1000 DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/1000/bus "
    machine.succeed(user + "mkdir ~/art && cp ${document} ~/art/sample.kra'")
    machine.succeed(user + "systemd-run --user nautilus --select /home/alice/art/sample.kra'")
    uri = "file:///home/alice/art/sample.kra"
    key = hashlib.md5(uri.encode()).hexdigest()
    machine.wait_until_succeeds(f"ls /home/alice/.cache/thumbnails/*/{key}.png", timeout=45)
    # GNOME starts in Overview. Leave it to inspect the rendered thumbnail.
    machine.send_key("esc")

    def wait_for_colour(colour: bytes, pixels: int) -> None:
        def visible(_last_try: bool) -> bool:
            with machine._managed_screenshot() as frame:
                return frame.read_bytes().count(colour) > pixels
        retry(visible, timeout=timedelta(seconds=30))

    wait_for_colour(bytes([0, 0, 255]), 300)
    machine.screenshot("thumbnail")
    # Use the same D-Bus request as Space without depending on keyboard focus.
    machine.succeed(user + "gdbus call --session -d org.gnome.NautilusPreviewer "
                    "-o /org/gnome/NautilusPreviewer -m org.gnome.NautilusPreviewer2.ShowFile "
                    + uri + ' "" false ""' + "'")
    wait_for_colour(bytes([255, 0, 0]), 10000)
    machine.screenshot("canvas")
  '';
}
