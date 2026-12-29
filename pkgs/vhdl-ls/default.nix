{
  lib,
  fetchFromGitHub,
  vhdl_ls,
  nix-update-script,
  version ? "unstable-2026-12-29",
  rev ?
    if lib.hasPrefix "unstable-" version then
      "d0afc959a71ec276d43f57edec0649c2e01f052c"
    else
      "v${version}",
  hash ? "sha256-/Ja1AsVLrgJE0wdMrPpoNENNaAUnmZ+RC6AvDYv0iUk=",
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
