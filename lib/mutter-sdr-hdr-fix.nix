# Preserve native HDR while optionally correcting SDR content per output.
# Keep the implementation and its native rendering tests in the package source.
{ mutter, fetchFromGitHub }:
if mutter.version != "50.4" || (mutter.zenosSdrHdrCorrection or false) then mutter else
import (fetchFromGitHub {
  owner = "doromiert";
  repo = "zenos-mutter";
  rev = "1e695e4610a93996baa2c4c546a616e5de7057ff";
  hash = "sha256-uEflqPztRpUL+FO3MNIEur8c+gO+xl/rFGr19PV0u1Y=";
}) { inherit mutter; }
