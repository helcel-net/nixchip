{
  lib,
  fetchFromGitHub,
  magic-vlsi,
  nix-update-script,
  version ? "unstable-2026-12-16",
  rev ?
    if lib.hasPrefix "unstable-" version then "2d29aa6a8c54efd5b146f0a47826a9c10341e43c" else version,
  hash ? "sha256-Op8hwCuvsqzz5OtIJWTjqBsMmHGhWeCTeCcJjFjAAxo=",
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
