{
  lib,
  fetchFromGitHub,
  xschem,
  nix-update-script,
  version ? "unstable-2026-12-16",
  rev ?
    if lib.hasPrefix "unstable-" version then "64de243c3b45113c553a09f748d91683f0b33358" else version,
  hash ? "sha256-V1ro5t22HoVUPoYQvQvqDYmd5ywnVYhXiWlVv54OY0E=",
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
