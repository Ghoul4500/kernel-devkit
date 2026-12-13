{
  description = "Linux kernel devkit";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nixpkgs, rust-overlay, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        overlays = [ rust-overlay.overlays.default ];
      };
      rust = pkgs.rust-bin.fromRustupToolchainFile ../rust-toolchain.toml;
      muslCc = "${pkgs.pkgsStatic.stdenv.cc}/bin/x86_64-unknown-linux-musl-gcc";
    in
    {
      devShells.${system} = {
        # kernel work
        default = pkgs.mkShell {
          inputsFrom = [ pkgs.linux_latest ];
          packages = with pkgs; [
            b4
            qemu
            ccache
          ];
          hardeningDisable = [ "all" ];
        };

        # developing kdev
        devkit = pkgs.mkShell {
          packages = [ rust ];
          CARGO_TARGET_X86_64_UNKNOWN_LINUX_MUSL_LINKER = muslCc;
          CC_x86_64_unknown_linux_musl = muslCc;
        };
      };
    };
}
