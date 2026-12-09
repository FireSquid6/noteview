{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };
  outputs = { nixpkgs, ... }:
  let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
  in {
    packages.${system} = {
      noteview = pkgs.callPackage ./nix/noteview.nix { };
      mdserve = pkgs.callPackage ./nix/mdserve.nix { };
    };

    devShells.${system}.default = pkgs.mkShell {
      buildInputs = with pkgs; [
        bun
        nodejs
        flyctl
        libgcc
      ];
    };
  };
}
