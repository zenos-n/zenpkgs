# Zen URL Dispatcher

[Zen URL Dispatcher](https://github.com/zenos-n/zen-url-dispatcher) selects a
desktop application for incoming HTTP and HTTPS links. The program defaults
to disabled. Each user can opt in separately, and `system.programs.url-dispatcher`
provides inherited defaults.

## Open YouTube videos in TubeFin

```zcfg
users.alex.programs.gnosis = {
  enable = true;
  defaultBrowser = true;
};
users.alex.programs.tubefin.enable = true;
users.alex.programs.url-dispatcher = {
  enable = true;
  fallbackBrowser = "com.neg-zero.Gnosis.desktop";
  youtubeApplication = "com.neg-zero.Tubefin.desktop";
};
```

The dispatcher becomes the first handler for desktop HTTP and HTTPS requests.
Gnosis still handles HTML files and unmatched URLs. TubeFin still handles
`tubefin:` directly. Keep the dispatcher selected if the browser asks to
take over web links. Links followed inside the browser stay subject to its
own navigation policy.

The YouTube rule covers watch, playlist, Shorts, live, embed and short
`youtu.be` links for supported videos and playlists. Channels, search, login,
redirects and unrelated sites stay in the browser. The dispatcher passes
the original URL through, including query parameters and fragments.
The player decides how to handle timestamps and playlist context.

## Add a site rule

```zcfg
users.alex.programs.url-dispatcher.routes.docs = {
  application = "org.example.Reader.desktop";
  domains = [ "docs.example.org" "manual.example.net" ];
  includeSubdomains = false;
  paths = [ "/guide" "/reference" ];
};
```

Install target applications separately. Use desktop IDs that accept URLs.
Names are tried in bytewise order, followed by `youtubeApplication` when set
and finally `fallbackBrowser` (Gnosis by default). An unavailable target falls
back to the browser. Omit `paths` to match all pages. A prefix like `/guide`
includes `/guide/start` and excludes `/guides`. Subdomains require opt-in.
A domain in a query or a longer, unrelated hostname does not match.

The module installs `com.neg-zero.URLDispatcher`, also available as
`apps.browsers.zen-url-dispatcher`. Override `package` to test a compatible
build. Home Manager generates `$XDG_CONFIG_HOME/zen-url-dispatcher/config.ini`.
Change the ZCFG and rebuild to adjust it. Disable the module and rebuild to
return HTTP and HTTPS to the existing browser association.

## Check the active rules

```sh
gio mime x-scheme-handler/https
zen-url-dispatcher --check-config
zen-url-dispatcher --dry-run -- 'https://youtu.be/YpPxGsELTgU' 'https://example.org'
```

The dry run prints one configured desktop ID per URL and launches nothing.
The dispatcher has no daemon or persistent browsing log.
