{
  fetchFromGitHub,
  klayout,
  nix-update-script,
  version ? "unstable-2026-12-08",
  rev ?
    if builtins.match ".*unstable.*" version != null then
      "723bef04261232d3965dfb58a7b45ca1cede387b"
    else
      "v${version}",
  hash ? "sha256-INFrqGM8LrfCSI2pSRYdYF8OpIXEiBhG5DM+ZHNR8OU=",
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
