"""Compile the program schema and run the installed binary on its generated INI."""
import argparse
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "lib/zen-dsl"))
from zenlang import parse_file
from zenlang.compiler import compile_zmdl_mount

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--nixpkgs", type=Path, required=True)
parser.add_argument("--home-manager", type=Path, required=True)
parser.add_argument("--dispatcher", type=Path, required=True)
args = parser.parse_args()
with tempfile.TemporaryDirectory(prefix="url-module-") as directory:
    work = Path(directory)
    compiled = work / "module.nix"
    compiled.write_text(compile_zmdl_mount(
        parse_file(ROOT / "modules/programs/url-dispatcher.zmdl"), root=ROOT))
    cases = json.loads(subprocess.check_output([
        "nix-instantiate", "--eval", "--strict", "--json",
        ROOT / "tests/url-dispatcher-module.nix",
        "--arg", "nixpkgs", str(args.nixpkgs.resolve()),
        "--arg", "homeManager", str(args.home_manager.resolve()),
        "--arg", "moduleFile", str(compiled),
    ]))
    env = dict(os.environ, HOME=directory, XDG_CONFIG_HOME=directory)
    path = work / "zen-url-dispatcher/config.ini"
    path.parent.mkdir()
    urls = [
        "https://youtu.be/YpPxGsELTgU", "https://www.youtube.com/results?search_query=test",
        "https://sub.example.org/docs/a", "https://example.net/guides",
        "https://example.com/", "https://www.example.com/",
    ]
    for name, config in cases.items():
        path.write_text(config)
        subprocess.run([args.dispatcher, "--check-config"], env=env, check=True)
        actual = subprocess.check_output(
            [args.dispatcher, "--dry-run", "--", *urls], env=env, text=True).splitlines()
        browser = "org.example.Browser.desktop"
        expected = ["com.neg-zero.Gnosis.desktop"] * len(urls) if name == "bare" else [
            "com.neg-zero.Tubefin.desktop", browser, "org.example.Reader.desktop",
            browser, "org.example.Exact.desktop", browser,
        ]
        assert actual == expected, (actual, expected)
    print("URL dispatcher schema, MIME priorities, validation and native routing passed")
