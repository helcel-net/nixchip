{
  fetchFromGitHub,
  klayout,
  nix-update-script,
  version ? "unstable-2026-12-22",
  rev ?
    if builtins.match ".*unstable.*" version != null then
      "9fe280328619d09323152edb1ce27fd35883e320"
    else
      "v${version}",
  hash ? "sha256-T8Oj3QhJns3s49MhLyAUxNthwYTDADBRnaAaER3cwvA=",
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
