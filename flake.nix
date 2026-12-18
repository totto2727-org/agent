{
  inputs = {
    nixpkgs.url = "https://flakehub.com/f/NixOS/nixpkgs/0.1";
    moonbit-overlay = {
      url = "github:moonbit-community/moonbit-overlay/85573a36872d7fa6f8753ea0da7bdbe056d6301f";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    model = {
      url = "github:totto2727-org/model";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.moonbit-overlay.follows = "moonbit-overlay";
    };
  };

  outputs =
    {
      nixpkgs,
      moonbit-overlay,
      model,
      ...
    }:
    let
      supportedSystems = [
        "aarch64-darwin"
        "aarch64-linux"
        "x86_64-linux"
      ];
      forEachSystem = nixpkgs.lib.genAttrs supportedSystems;
    in
    {
      devShells = forEachSystem (
        system:
        let
          pkgs = import nixpkgs {
            inherit system;
            overlays = [ moonbit-overlay.overlays.default ];
          };
          packages = [
            pkgs.moonbit-bin."v0.10.22+124d61d05+738607b"
          ]
          ++ nixpkgs.lib.optionals (model.packages ? ${system}) [
            model.packages.${system}.model_gen
          ];
        in
        rec {
          default = pkgs.mkShell {
            inherit packages;
            shellHook = ''
              # Enable Git Hook
              vp config
            '';
          };
          ci = default.overrideAttrs (_: {
            shellHook = "";
          });
        }
      );
    };
}
