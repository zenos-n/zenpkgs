{ nixpkgs, homeManager, moduleFile }:
let
  lib = import (nixpkgs + "/lib");
  package = {
    type = "derivation";
    outPath = "/nix/store/url-dispatcher-test";
    drvPath = "/nix/store/url-dispatcher-test.drv";
  };
  pkgs.zenos.com.neg-zero.URLDispatcher = package;
  make = cfg: user: import moduleFile { inherit lib cfg pkgs user; config = { }; };
  schema = (make { } null).schema;
  evaluate = config: (lib.evalModules { modules = [ schema { inherit config; } ]; }).config;
  action = config: user: builtins.head (make (evaluate config) user).actions;
  run = config: ((action ({ enable = true; } // config) "tester").home-manager.users.tester).content;
  valid = config: lib.all (check: check.assertion) (run config).assertions;

  browser = "com.neg-zero.Gnosis.desktop";
  dispatcher = "com.neg-zero.URLDispatcher.desktop";
  player = "com.neg-zero.Tubefin.desktop";
  fallback = "org.example.Browser.desktop";
  route = { domains = [ "example.org" "example.net" ]; application = "org.example.Reader.desktop"; };
  settings = {
    fallbackBrowser = fallback;
    youtubeApplication = player;
    routes = {
      first = route // { includeSubdomains = true; paths = [ "/guide" "/docs" ]; };
      second = { domains = [ "example.com" ]; application = "org.example.Exact.desktop"; };
    };
  };
  selected = run settings;
  defaults = evaluate { };
  mimeOptions = (import (homeManager + "/modules/misc/xdg/mime-apps.nix") {
    inherit lib pkgs; config = { };
  }).options;
  # Check the real Home Manager type and merge order alongside existing defaults.
  merged = (lib.evalModules {
    modules = [
      { options = mimeOptions; }
      { xdg.mimeApps = selected.xdg.mimeApps; }
      { xdg.mimeApps.defaultApplications = {
          "x-scheme-handler/http" = [ browser ];
          "x-scheme-handler/https" = [ browser ];
          "x-scheme-handler/tubefin" = [ player ];
          "text/html" = [ browser ];
        };
      }
    ];
  }).config.xdg.mimeApps.defaultApplications;
in
assert !defaults.enable && defaults.youtubeApplication == null && defaults.fallbackBrowser == browser;
assert !(action { } "tester").home-manager.users.tester.condition;
assert builtins.attrNames (action { enable = true; } "tester").home-manager.users == [ "tester" ];
assert selected.home.packages == [ package ];
assert builtins.attrNames selected == [ "assertions" "home" "xdg" ];
assert selected.xdg.mimeApps.enable;
assert merged == {
  "x-scheme-handler/http" = [ dispatcher browser ];
  "x-scheme-handler/https" = [ dispatcher browser ];
  "x-scheme-handler/tubefin" = [ player ];
  "text/html" = [ browser ];
};
assert valid settings && valid { };
assert !valid { fallbackBrowser = dispatcher; };
assert !valid { youtubeApplication = "invalid"; };
assert !valid { routes."bad/key" = route; };
assert !valid { routes.docs = route // { application = dispatcher; }; };
assert lib.all (domains: !valid { routes.docs = route // { inherit domains; }; })
  [ [ ] [ "bad..domain" ] [ "example.com:81" ] [ "x.org;another.org" ] [ "-bad.org" ] ];
assert lib.all (paths: !valid { routes.docs = route // { inherit paths; }; })
  [ [ "no-slash" ] [ "/one/../two" ] [ "/bad\nDomains=other.org" ] [ "/bad;path" ] ];
{
  bare = (run { }).xdg.configFile."zen-url-dispatcher/config.ini".text;
  configured = selected.xdg.configFile."zen-url-dispatcher/config.ini".text;
}
