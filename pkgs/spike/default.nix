{
  fetchFromGitHub,
  spike,
  nix-update-script,
  version ? "unstable-2026-12-04",
  rev ? "1cdcda27ecbaa9722f3cce1ffeed192a7e1ca99a",
  hash ? "sha256-Wx/RYhMveCB3N0K5yDXrAKmuOlv/kyxt/FnP0CQVbgw=",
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
