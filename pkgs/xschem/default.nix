{
  lib,
  fetchFromGitHub,
  xschem,
  nix-update-script,
  version ? "unstable-2026-12-08",
  rev ?
    if lib.hasPrefix "unstable-" version then "d319e03f1ad56d98e1d4d61c42a822f25c6224be" else version,
  hash ? "sha256-XK+XI7svFW9NY22oahIME8KuKGj3+w77ZVUrbK3G1lE=",
  ...
}:

xschem.overrideAttrs (old: {
  inherit version;
  src = fetchFromGitHub {
    owner = "StefanSchippers";
    repo = "xschem";
    inherit rev hash;
  };
  passthru = (old.passthru or { }) // {
    updateScript = nix-update-script {
      attrPath = "xschem";
      extraArgs = [ "--version=branch" ];
    };
    nixchipUpdate = true;
    nixchipCI = true;
  };
})
