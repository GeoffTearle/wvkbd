{
  description = "wvkbd config dev dependencies";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    systems.url = "github:nix-systems/default";
    flake-utils = {
      url = "github:numtide/flake-utils";
      inputs.systems.follows = "systems";
    };
  };

  outputs = {
    nixpkgs,
    flake-utils,
    ...
  }:
    flake-utils.lib.eachDefaultSystem (
      system: let
        pkgs = nixpkgs.legacyPackages.${system};
      in {
        devShells.default = pkgs.mkShell {
          name = "wvkbd shell";
          packages = with pkgs; [
            stdenv
            bear
            wayland-scanner
            wayland
            pango
            glib
            harfbuzz
            cairo
            pkg-config
            libxkbcommon
            scdoc
          ];
        };
      }
    );
}
