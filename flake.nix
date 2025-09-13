{
  description = "Betaflight Configurator";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }: 
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      packages.${system}.default = pkgs.stdenv.mkDerivation rec {
        pname = "betaflight-configurator";
        version = "master";

        src = pkgs.fetchFromGitHub {
          owner = "betaflight";
          repo = "betaflight-configurator";
          rev = "master";
          # Update this hash - run nix build once to get the correct hash
          hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
        };

        nativeBuildInputs = with pkgs; [
          nodejs_20
          python3
        ];

        buildPhase = ''
          export HOME=$TMPDIR
          npm ci
          npm run build
        '';

        installPhase = ''
          mkdir -p $out/share/betaflight-configurator
          cp -r dist/* $out/share/betaflight-configurator/
          
          mkdir -p $out/bin
          cat > $out/bin/betaflight-configurator << EOF
          #!/bin/sh
          exec ${pkgs.chromium}/bin/chromium \
            --app="file://$out/share/betaflight-configurator/index.html" \
            --enable-features=WebSerial \
            --disable-features=ChromeWebSerial \
            "\$@"
          EOF
          chmod +x $out/bin/betaflight-configurator
        '';
      };
    };
}
