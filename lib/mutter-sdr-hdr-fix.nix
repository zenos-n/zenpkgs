# Preserve native HDR while optionally correcting SDR content per output.
# Keep the implementation and its native rendering tests in the package source.
{ mutter, fetchFromGitHub }:
if !(builtins.elem mutter.version [ "50.4" "51.1" ]) || (mutter.zenosSdrHdrCorrection or false) then mutter else
import (fetchFromGitHub {
  owner = "doromiert";
  repo = "zenos-mutter";
  rev = "09d90f2d7c6206a458ec9089837bfb794544eff5";
  hash = "sha256-+Ab+DC3g9mvWULYfvupVFuJHYVG8m7729M3dynwSwA8=";
}) { inherit mutter; }
