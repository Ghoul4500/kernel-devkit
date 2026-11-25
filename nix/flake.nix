{
  description = "Linux kernel devkit";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { nixpkgs, ... }:
    let pkgs = nixpkgs.legacyPackages.x86_64-linux; in {
      devShells.x86_64-linux.default = pkgs.mkShell {
        inputsFrom = [ pkgs.linux_latest ];
        packages = with pkgs; [
          b4
        ];
        hardeningDisable = [ "all" ];
      };
    };
}
