{
  fetchFromGitHub,
  klayout,
  nix-update-script,
  version ? "unstable-2026-12-29",
  rev ?
    if builtins.match ".*unstable.*" version != null then
      "368d88a928ee2188cd366245cd83250360f34e8a"
    else
      "v${version}",
  hash ? "sha256-ZuU3K4Eo2hiVv9sl1bpyTE+lk1EwbCM/cs5XzSxcE1M=",
  ...
}:

klayout.overrideAttrs (old: {
  inherit version;
  src = fetchFromGitHub {
    owner = "KLayout";
    repo = "klayout";
    inherit rev hash;
  };
  passthru = (old.passthru or { }) // {
    updateScript = nix-update-script { };
    nixchipUpdate = true;
    nixchipCI = true;
  };
})
