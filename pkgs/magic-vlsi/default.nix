{
  lib,
  fetchFromGitHub,
  magic-vlsi,
  nix-update-script,
  version ? "unstable-2026-12-22",
  rev ?
    if lib.hasPrefix "unstable-" version then "053bb638b299ae7f7c254b6696940c1704573349" else version,
  hash ? "sha256-NcKdYXAdk+UAAYeycsLtf1d/rzeKIAqWB+BGarlE3dU=",
  ...
}:

magic-vlsi.overrideAttrs (old: {
  inherit version;
  src = fetchFromGitHub {
    owner = "RTimothyEdwards";
    repo = "magic";
    inherit rev hash;
  };
  passthru = (old.passthru or { }) // {
    updateScript = nix-update-script { };
    nixchipUpdate = true;
    nixchipCI = true;
  };
})
