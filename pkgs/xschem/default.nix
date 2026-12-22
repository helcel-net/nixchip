{
  lib,
  fetchFromGitHub,
  xschem,
  nix-update-script,
  version ? "unstable-2026-12-22",
  rev ?
    if lib.hasPrefix "unstable-" version then "e21a076c3f2de0c9360264219c7241e476522c87" else version,
  hash ? "sha256-OLXeYpvjsVtFv55llkcD4k8feH4V1+v2uKX8p9t6ys8=",
  ...
}:

xschem.overrideAttrs (old: {
  inherit version;
  src = fetchFromGitHub {
    owner = "StefanSchippers";
    repo = "xschem";
    inherit rev hash;
  };
  passthru = (old.passthru or { }) // {
    updateScript = nix-update-script {
      attrPath = "xschem";
      extraArgs = [ "--version=branch" ];
    };
    nixchipUpdate = true;
    nixchipCI = true;
  };
})
