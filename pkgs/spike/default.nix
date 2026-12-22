{
  fetchFromGitHub,
  spike,
  nix-update-script,
  version ? "unstable-2026-12-22",
  rev ? "7b0bced84fcb4d562db2ab5f93d563eb174d31dc",
  hash ? "sha256-or6ONMzgD1LzvU17iW/TgOmCTu1RWcpF0XooVDcjzBk=",
  ...
}:

spike.overrideAttrs (old: {
  inherit version;
  src = fetchFromGitHub {
    owner = "riscv-software-src";
    repo = "riscv-isa-sim";
    inherit rev hash;
    # berkeley-softfloat-3 became a submodule upstream.
    fetchSubmodules = true;
  };
  # installCheckPhase runs a RISC-V hello-world via spike+pk; the CLI flags
  # change across releases and the test breaks against HEAD.
  doInstallCheck = false;
  passthru = (old.passthru or { }) // {
    updateScript = nix-update-script {
      attrPath = "spike";
      extraArgs = [ "--version=branch" ];
    };
    nixchipUpdate = true;
    nixchipCI = true;
  };
})
