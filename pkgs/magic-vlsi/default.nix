{
  lib,
  fetchFromGitHub,
  magic-vlsi,
  nix-update-script,
  version ? "unstable-2026-12-29",
  rev ?
    if lib.hasPrefix "unstable-" version then "c0c9c8f4e1b47137ecb867df328c3bf1b181902c" else version,
  hash ? "sha256-Fxwuh7TJCtUjIcE3jv6aW5KjksgroltoyeuA3RfaH7c=",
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
