{
  description = "flake to run  unturned server";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config = {
            allowUnfree = true; # <--- enable unfree packages
          };
        };
      in
      {
        devShells.default = pkgs.mkShell
          {
            buildInputs = with pkgs;[
              steamcmd
              steam-run
            ];

            shellHook = ''
              alias update_server="steamcmd +force_install_dir \"$(pwd)\"/server +login anonymous +app_update 1110390 validate +exit"
            '';
          };
      });
}
