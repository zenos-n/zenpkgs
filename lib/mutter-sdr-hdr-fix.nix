# Preserve native HDR while optionally correcting SDR content per output.
# Keep the implementation and its native rendering tests in the package source.
{ mutter, fetchFromGitHub }:
if mutter.version != "50.4" || (mutter.zenosSdrHdrCorrection or false) then mutter else
import (fetchFromGitHub {
  owner = "doromiert";
  repo = "zenos-mutter";
  rev = "0b82ff46c1888036c0fd34b3693a504c58afcc9f";
  hash = "sha256-dSe9kwQlaWVz6xhII6l3DyBPmOgKkND2ysbCzb4+iEQ=";
}) { inherit mutter; }
