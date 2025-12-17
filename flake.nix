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
            allowUnfree = true;
          };
        };
      in
      {
        devShells.default = pkgs.mkShell
          {
            buildInputs = with pkgs;[
              steamcmd
              steam-run
              steam
            ];

            shellHook =
              let
                flakeRoot = toString ./.; # корень флейка
              in
              ''
                ls ${flakeRoot}/server
                alias update_server="steamcmd +force_install_dir \"${flakeRoot}/server\" +login anonymous +app_update 1110390 validate +exit"
              '';
          };
      });
}
