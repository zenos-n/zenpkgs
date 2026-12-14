# TubeFin

Enable TubeFin for a user:

```zcfg
users.alex.programs.tubefin.enable = true;
```

`system.programs.tubefin.enable` supplies an inherited program default. The
module defaults to disabled and installs `com.neg-zero.Tubefin` for enabled
users. `package` can select another compatible derivation. Direct package
selection also works through `packages.com.neg-zero.Tubefin` or the existing
`packages.byCategories.apps.video.tubefin` compatibility view.

The package pins TubeFin 1.7.11 and yt-dlp 2026.11.23. It uses the upstream
`default.nix`, including the app-local GTK HDR backport and WebKitGTK login.
HDR applies to explicitly HDR video; windows, controls and menus remain SDR.
Automatic quality uses the current monitor's physical height; higher resolutions
remain available manually. Signed-in metadata is combined with usable public
adaptive streams for public videos. Resume is offered by toast using local or
YouTube account progress; it is applied only when Resume is pressed.

Accounts, KeePassXC pairing, settings, media and history remain app-managed.
The module writes no credentials or application configuration, leaves HTTP(S) browser associations unchanged, opens no firewall ports, and does not start a background service.
KeePassXC autofill uses the installed `keepassxc-proxy` with Browser Integration
enabled. Sessions and cookies stay under the user's XDG configuration directory.

Home recommendations follow a continuous YouTube continuation chain, keeping
live cards for the current viewport and one above and below. Ctrl+R reloads Home
with a Cancel toast, preserving the existing feed until replacement data arrives.
Upward scrolling must stop at the top before a new gesture can refresh. Playback
settings offer persisted Default and Nearest Neighbor video scaling.

Nested playback pickers preserve the settings panel and restore its native input
grab, so outside clicks and the settings button work after a quality change.
Parent popup teardown and recreation use separate event-loop dispatches to avoid
recreating a native popup during dismissal.

Windowed controls span the full playback content width, including black margins
around the video, or float above the page after
scrolling past it, without reserving layout space. Fullscreen controls hide on
pointer leave and use the idle timer while hovered. Buttons and menus stay usable.
Sidebar resizing measures pointer movement in stable page coordinates.

Incoming desktop links use `tubefin:https://youtu.be/VIDEO_ID` or
`tubefin://youtu.be/VIDEO_ID`. The program module registers only the dedicated
`tubefin:` scheme. The desktop entry also offers Open With for HTTP(S), without
making TubeFin the default browser. `tubefin URL` forwards video/playlist links
to the existing instance. Unsupported links show a toast.

For automatic desktop routing of standard YouTube video and playlist links,
enable [Zen URL Dispatcher](url-dispatcher.md) and set its
`youtubeApplication` to `com.neg-zero.Tubefin.desktop`.
