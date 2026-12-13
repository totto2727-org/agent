{
  inputs = {
    nixpkgs.url = "https://flakehub.com/f/NixOS/nixpkgs/0.1";
    # Keep in sync with NIXPKGS in plugins/totto2727-verification/skills/statechart/scripts/run.ts.
    statechart-nixpkgs.url = "github:NixOS/nixpkgs/2786a2a72088ecf32aea5b3ec52099e6a7cff78f";
  };

  outputs =
    {
      nixpkgs,
      statechart-nixpkgs,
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
          };
          statechartPkgs = statechart-nixpkgs.legacyPackages.${system};
        in
        rec {
          default = pkgs.mkShell {
            # Provide the TLC and Java that the statechart runner resolves without these variables.
            TLA2TOOLS = "${statechartPkgs.tlaplus}/share/java/tla2tools.jar";
            JAVA = "${statechartPkgs.temurin-bin-25}/bin/java";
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
