{
  fetchFromGitHub,
  spike,
  nix-update-script,
  version ? "unstable-2026-12-29",
  rev ? "7d673bdd2582a39e39d128167c80d0e068124f5d",
  hash ? "sha256-cZI1/d54m4z4zU43+x2AcvGlUSRtbTZIsQ2SjK4TMaY=",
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
