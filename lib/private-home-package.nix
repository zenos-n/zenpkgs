{ package, command, token, zenfs, symlinkJoin, makeWrapper, lib }:
symlinkJoin {
  name = "${package.name}-zenfs";
  paths = [ package ];
  nativeBuildInputs = [ makeWrapper ];
  postBuild = ''
    rm "$out/bin/${command}"
    makeWrapper ${zenfs}/bin/zen-compat "$out/bin/${command}" \
      --run 'if [ ! -d "$HOME/.private" ]; then exec ${package}/bin/${command} "$@"; fi' \
      --add-flags 'run ${token} -- ${package}/bin/${command}'
    for executable in ${package}/bin/*; do
      if [ "$(basename "$executable")" != '${command}' ] && \
          [ "$(readlink -f "$executable")" = "$(readlink -f ${package}/bin/${command})" ]; then
        target="$out/bin/$(basename "$executable")"
        rm "$target"
        ln -s '${command}' "$target"
      fi
    done
    for desktop in ${package}/share/applications/*.desktop; do
      if [ -f "$desktop" ] && grep -Fq '${package}/bin/${command}' "$desktop"; then
        target="$out/share/applications/$(basename "$desktop")"
        rm "$target"
        substitute "$desktop" "$target" \
          --replace-fail '${package}/bin/${command}' "$out/bin/${command}"
      fi
    done
    for service in ${package}/share/dbus-1/services/*; do
      if [ -f "$service" ] && grep -Fq '${package}/bin/${command}' "$service"; then
        target="$out/share/dbus-1/services/$(basename "$service")"
        rm "$target"
        substitute "$service" "$target" \
          --replace-fail '${package}/bin/${command}' "$out/bin/${command}"
      fi
    done
  '';
  inherit (package) meta version;
  passthru = (package.passthru or { }) // lib.optionalAttrs (package ? src) { inherit (package) src; };
}
