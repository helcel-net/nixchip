{
  fetchFromGitHub,
  klayout,
  nix-update-script,
  version ? "unstable-2026-12-04",
  rev ?
    if builtins.match ".*unstable.*" version != null then
      "a5f9de85ff66f6d057ac4111bcd6a4a7e5eb7d48"
    else
      "v${version}",
  hash ? "sha256-x5WGb3cKxnE39ufPQkEsk7mRmTd4v9XbX0mmZOERlNQ=",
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
