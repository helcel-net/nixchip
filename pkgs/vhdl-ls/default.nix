{
  lib,
  fetchFromGitHub,
  vhdl_ls,
  nix-update-script,
  version ? "unstable-2026-12-16",
  rev ?
    if lib.hasPrefix "unstable-" version then
      "4146be55aa3c68cec240de0a14fbe853449dac62"
    else
      "v${version}",
  hash ? "sha256-qoBgwPEIx+CNzo+cwpPJlCW2HA01bubwqTT7ipyuSNM=",
  cargoHash ? "sha256-fjK0tdIiAUdKFZRVMucHb9AaN99M6gd8OivqMoqz9Ds=",
  ...
}:

vhdl_ls.overrideAttrs (old: {
  inherit version;
  # buildRustPackage reads cargoHash from its original args, so overrideAttrs
  # cannot reach it, while src comes from finalAttrs and does follow the
  # override. Re-point the vendor FOD's hash so it matches the bumped rev.
  cargoDeps = old.cargoDeps.overrideAttrs (o: {
    vendorStaging = o.vendorStaging.overrideAttrs { outputHash = cargoHash; };
  });
  src = fetchFromGitHub {
    owner = "VHDL-LS";
    repo = "rust_hdl";
    inherit rev hash;
  };
  passthru = (old.passthru or { }) // {
    updateScript = nix-update-script {
      attrPath = "vhdl-ls";
      extraArgs = [ "--version=branch" ];
    };
    nixchipUpdate = true;
    nixchipCI = true;
  };
})
