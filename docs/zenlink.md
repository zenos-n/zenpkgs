# ZenLink

ZenLink replaces the former ADB/Termux bridge with a native KDE Connect Android
fork and a GSConnect-based GNOME desktop service. Both desktop package selectors
`system.zenlink` and `desktops.gnome.extensions.zenlink-indicator` resolve to the
same derivation. Existing package IDs are retained.

Enable the system capability in ZCFG:

```zcfg
system.programs.zenlink.enable = true;
```

The existing `desktops.gnome.extensions.zenlink-indicator.enable` selector also
enables this capability. The module installs the desktop package, enables
`zenlink@zenos-n.github.io`, disables `gsconnect@andyholmes.github.io`, and creates
the `zenlink.service` user unit and `org.zenos.ZenLink` D-Bus activation file.
`autoStart = false` leaves on-demand activation available without starting the
service at login. Per-user `users.<name>.programs.zenlink` preferences can override
the system's session defaults; host webcam/firewall setup requires the system
capability.

The host uses the selected kernel's v4l2loopback package, `/dev/video10` named
`ZenLink Phone`, exclusive capabilities, and an active-user udev access rule.
TCP and UDP ports 1716–1764 are opened for local-network discovery and transfer.
The desktop service creates dedicated ZenLink playback and microphone devices
through PulseAudio/PipeWire-Pulse. Its wrapped GStreamer runtime includes the
base, good and bad plugin sets.

Pair using the native ZenLink Android app (`org.zenos.zenlink`, or
`org.zenos.zenlink.debug` for development). Streaming settings live on the phone:
phone microphone and camera feed the PC, and PC playback feeds the phone by
default. Camera and microphone selection can change during streaming. Pairing,
certificates and media preferences remain writable at runtime. Existing
GSConnect/KDE Connect data is preserved separately.

The desktop source is pinned by the `source-zenlink` flake input to an immutable
revision of [zenos-n/zenlink-gnome](https://github.com/zenos-n/zenlink-gnome).
The Android companion is published at
[zenos-n/zenlink-android](https://github.com/zenos-n/zenlink-android); its local
checkout and APK build live in `~/Projects/ZenLink/app`. Desktop activation does
not install anything on a phone.

Run `nix build .#checks.x86_64-linux.zenlink-integration` to build the desktop
package, validate both selectors, evaluate the real NixOS/Home Manager graph,
check startup/disabled/manual behavior and kernel matching, and run the media
protocol tests. This check never connects to a phone or activates the host.


Phone webcam capture uses the Android hardware H.264 encoder at up to 1280×720,
30 fps, with continuous Camera2 recording/auto-exposure. Video has a bounded
four-frame credit window and recovers dropped access units at keyframes. The
Android and desktop updates are required together. The legacy reverse PC-camera
preview remains JPEG-based.

The desktop decodes AVC once and publishes a native PipeWire `Video/Source`
(`ZenLink Phone`) for Snapshot and camera portals, alongside `/dev/video10` for
V4L2 clients. This avoids the V4L2 monitor caching `exclusive_caps` as output-only
before the producer starts. Raw preview bytes are framed independently of pipe
read boundaries, and encoded camera writes are queued/acknowledged only after
being written to the decoder. The package includes the PipeWire GStreamer plugin.


## Quest workspace / PCVR

ZenLink73 includes the native C++ backend and portal-free GNOME workspace bridge.
The existing ZenLink extension owns a systemd user socket; the native streaming
process starts for a receiver and exits when idle. No separate Quest Workspace
extension is required. ZenLink's **VR & Desktop** entry opens libadwaita preferences
for WiVRn/SteamVR runtime selection, runtime-specific startup apps and immersive
overlays within the existing PCVR stream.

The first integrated login archives and uninstalls the prototype Quest extension,
retires its host service and standalone launcher, and preserves private receiver
pairing/configuration. Changed GNOME extension code needs a new login. A private
user-service `PrivateTmp` sandbox must not be applied to the mapped-Mutter startup
guard: it prevents access to the compositor's proc metadata.

Verified PC-only: native package/CTest, inherited socket + TLS authenticated
WebSocket and idle exit, private setup idempotency, mock-systemd lifecycle and
migration/archive/pair preservation, packaged PC environment, settings entry and
libadwaita window offscreen. Live headset/PCVR acceptance remains pending; the
user requested no headset tests during this integration.


The catalog build uses its existing final-package recipe helper so workspace
checks resolve the same overridden Mutter as the running desktop. The legacy
upstream package set intentionally excludes overlay overrides and must not be
used to decide runtime capture compatibility. The integration check asserts that Mutter50.4 carries the tested touch-focus
guard and workspace support is enabled. Installation checks also match the
prepared guard library against the live compositor's mapped library.

ZenLink74 adds USB setup/reconnection, quality↔responsiveness controls, pointer
hover before keyboard focus, physical monitor streams and explicit resizable
virtual monitors at120Hz. Native stream production is capped at120fps; physical
sources retain their actual cadence and Mutter50.4 window capture remains60fps.
Virtual outputs resize through variable-rate PipeWire negotiation with a120fps
maximum, retaining the same output/session. Focus loss stops encoding/input while
retaining a bounded consumer; disconnect removes the output. Automatic oversized
displays for normal window resizing remain disabled. No further Mutter patch or
physical HDMI mode changes are part of this release.

The receiver can align monitor panels using temporary on-screen AprilTags. Camera2
frames and OpenCV pose estimation stay on Quest; markers disappear before capture
resumes. The native helper has timeout/Escape/cancel/disconnect cleanup. Unknown
screen widths require user input. Camera permission is requested only when aligning.

Verified: five native CTests, real isolated GNOME50.4 virtual output creation/four
landscape/portrait resizes at120Hz plus consumption pause/resume and removal,
fake-ADB USB selection/private pairing transfer, hardware HEVC, TLS/socket/idle,
offscreen settings and a Quest synthetic marker/known-distance pose fixture.
Physical USB and on-head alignment accuracy remain unverified. Receiver camera
permission is currently ungranted; calibration metadata remains unknown until it
is granted. PCVR hardware acceptance is still pending.


## MMS and RCS notification replies

The desktop messaging window supports attachments, attachment-only MMS, group
replies and the conversation's SIM. Attach up to 10 files / 3 MiB total; carrier
limits and charges still apply. File preparation and downloads are asynchronous,
with visible progress and errors. The Android app validates the complete request
before sending and reports phone acceptance/errors; this is not a carrier
delivery receipt. Both desktop and Android updates are needed.

For OnePlus Messages and Google Messages, RCS text replies use the phone app's
existing notification reply action, preserving its own transport/fallback
settings. Enable notification access and messaging-app notification sharing.
There is no full RCS history, new RCS chat, RCS file send, typing or read receipts:
stock Android restricts the single-registration APIs to privileged apps.
See https://source.android.com/docs/core/connect/ims-single-registration.

Validated with 142 Android unit tests, 27 native desktop messaging/notification
checks, a synthetic attachment transfer and a 3 MiB file with a slow dependency.
Native feedback measured 65.7 ms and the UI loop's maximum sampled gap 20.8 ms.
No actual SMS/MMS/RCS was sent during automated validation.


## Compact GTK4 messaging

Messages and notification replies now use a separate GTK4/libadwaita frontend
inspired by Monogram Desktop: a searchable conversation sidebar, unread filter,
group SMS/MMS, bounded attachments, drafts and a multiline composer. Narrow
windows collapse to one pane. Stories, stickers and Monero are omitted.

The package supplies `zenlink-messages` and its GTK4 runtime; the existing
paired-device service launches it without mixing GTK3 and GTK4 in one process.
Existing phone permissions, MMS validation, SIM choice and original phone-app
notification reply actions are retained. The RCS and delivery-status limits
described above still apply. No Android update is required for this UI change.

Native isolated checks cover 5,000 threads, slow 3-MiB attachment preparation,
group/SIM requests, expired RCS actions, drafts, URI prefill, disconnect/unpair,
and dark/narrow/HiDPI views. The packaged launcher presented and connected in
134 ms; sampled UI gaps stayed below 175 ms. All 27 existing SMS/notification
checks passed. Validation sent no real messages. Attribution/license is in the
frontend's `src/messaging/NOTICE.md`.

The frontend bundles its introspection runtime and compiled draft/window settings.
The launcher check clears inherited typelib and schema paths so the development
environment cannot mask missing package dependencies.

The composer now directly ports Monogram’s compact widget structure, 32–108px
height handling, control placement and original paper-plane SVG. Trailing blank
lines are trimmed for display, sidebar previews stay on one line, and idle
transport notes no longer add a permanent footer. Raw messages are preserved.

Conversations are anchored above the composer. Long histories open at the
newest message, and incoming messages follow the bottom only when the reader
is already there; scrolling up preserves the reading position. Native fixtures
cover short and long histories, chronological order, and both incoming-message
scroll states.
