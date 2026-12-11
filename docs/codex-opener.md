# Codex desktop links

The Codex CLI launcher defaults `BROWSER` to the packaged `xdg-open`. Its TUI uses
the webbrowser library for both web links and trusted local file links. That
library otherwise explicitly starts the default web browser even for `file://`
images, which can create a Gnosis window before the file reaches the image viewer.
The desktop opener honors MIME associations directly: images use the configured
image viewer, and HTTP/HTTPS links use the configured browser.

An explicit inherited `BROWSER` remains honored. This is a launcher setting;
upstream executable files, daemon manifests and checksums remain unchanged. The
private-home wrapper remains in use. Existing TUI processes adopt the default
when they are next launched.

An isolated regression against the exact webbrowser 1.2.4 dependency reproduces
browser routing for a local image, then verifies a single image-viewer launch,
normal HTTPS routing and the explicit override using private MIME associations,
fake desktop programs and a temporary HOME/XDG/D-Bus session.
