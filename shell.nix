# shell.nix — classic Nix shell for building Python packages with Capstone on macOS
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  name = "daplink-build-env";

  packages = with pkgs; [
    # direnv will not use package from here, but the upstream python
    # so pyocd should remove from requirements
    (python312.withPackages (ps: with ps; [
      pip
      setuptools
      virtualenv
      wheel
    ]))
    ];

  buildInputs = with pkgs; [
    clang
    llvm
    gcc-arm-embedded
  ];

}
