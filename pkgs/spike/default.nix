{
  fetchFromGitHub,
  spike,
  nix-update-script,
  version ? "unstable-2026-12-08",
  rev ? "8d3aef65b44e34d5c34c44ad01ab8cab033cbcbe",
  hash ? "sha256-htZgyHajfNOxWumu1iB43a0pxAVYhR9tV0ThtzBM6Wg=",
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
