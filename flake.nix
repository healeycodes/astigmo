{
  description = "Astigmo, a coding font evolved for astigmatism";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});

      astigmo = pkgs: pkgs.stdenvNoCC.mkDerivation {
        pname = "astigmo-font";
        version = "1.0";
        src = ./fonts;
        installPhase = ''
          runHook preInstall
          install -Dm644 -t $out/share/fonts/truetype/astigmo *.ttf
          runHook postInstall
        '';
        meta = {
          description = "Astigmo, a coding font evolved for astigmatism";
          platforms = pkgs.lib.platforms.all;
        };
      };
    in
    {
      packages = forAllSystems (pkgs: {
        default = astigmo pkgs;
        astigmo-font = astigmo pkgs;
      });

      overlays.default = final: _prev: {
        astigmo-font = astigmo final;
      };
    };
}
