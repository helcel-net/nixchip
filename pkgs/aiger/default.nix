{
  lib,
  fetchFromGitHub,
  aiger,
  nix-update-script,
  version ? "unstable-2026-12-08",
  rev ?
    if lib.hasPrefix "unstable-" version then
      "3fcb54954862c99cf45c6cd813087191c01fd215"
    else
      "refs/tags/rel-${version}",
  hash ? "sha256-Owg5gx+wftgteKqh+UhhnZBzecGup/dAwyzITiV9d+o=",
  ...
}:

aiger.overrideAttrs (old: {
  inherit version;
  src = fetchFromGitHub {
    owner = "arminbiere";
    repo = "aiger";
    inherit rev hash;
  };
  passthru = (old.passthru or { }) // {
    updateScript = nix-update-script {
      attrPath = "aiger";
      extraArgs = [ "--version=branch" ];
    };
    nixchipUpdate = true;
    nixchipCI = true;
  };
})
