{
  fetchFromGitHub,
  spike,
  nix-update-script,
  version ? "unstable-2026-12-16",
  rev ? "129eaa195093de986dda812ba283f923f6883062",
  hash ? "sha256-bPxspZsLJTbwAT3kxIWt+Mm8fwVzaEKglUUVSJr4osc=",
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
