{
  lib,
  fetchFromGitHub,
  magic-vlsi,
  nix-update-script,
  version ? "unstable-2026-12-08",
  rev ?
    if lib.hasPrefix "unstable-" version then "0a0690f68ace63ed2fd715bf5a72bf49824862f9" else version,
  hash ? "sha256-h/esrGOdDu+7U+/QU0AM3GrBXr7rSVCu2W8a1zr5RkA=",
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
