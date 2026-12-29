{
  lib,
  fetchFromGitHub,
  xschem,
  nix-update-script,
  version ? "unstable-2026-12-29",
  rev ?
    if lib.hasPrefix "unstable-" version then "3621d7bb84a7cd9cf5532c9d65526890d862decb" else version,
  hash ? "sha256-r3e1er8dTYy7Z7aOAYtOeY/ew0zYPkf2nEm+neBoB/I=",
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
