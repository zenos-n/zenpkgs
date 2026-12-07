# Preserve native HDR while optionally correcting SDR content per output.
# Keep the implementation and its native rendering tests in the package source.
{ mutter, fetchFromGitHub }:
if !(builtins.elem mutter.version [ "50.4" "51.1" ]) || (mutter.zenosSdrHdrCorrection or false) then mutter else
import (fetchFromGitHub {
  owner = "doromiert";
  repo = "zenos-mutter";
  rev = "2162a6e388470344985e0ea72d21eca28aa9e444";
  hash = "sha256-y+jTotjmsaBlXw0EjwCx10xjVBNWBEdFzdhyT+lrbXI=";
}) { inherit mutter; }
