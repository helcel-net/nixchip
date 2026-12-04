{
  lib,
  fetchFromGitHub,
  magic-vlsi,
  nix-update-script,
  version ? "unstable-2026-12-04",
  rev ?
    if lib.hasPrefix "unstable-" version then "6ca126a72484ac58d1a7116fe5a32ce162b9a15c" else version,
  hash ? "sha256-ABCuH6ijZYOaa8VE+2sNSJ7hW/mzB5HoMifg2Zt9P/Q=",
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
