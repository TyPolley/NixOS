{ self, inputs, ... }:

{
  flake.nixosModules.sysAniCli = { pkgs, ... }:

    let
      ani-cli = pkgs.stdenvNoCC.mkDerivation {
        pname = "ani-cli";
        version = "unstable";
        
        #if upstream changes, you might need a new hash

        src = pkgs.fetchFromGitHub {
          owner = "pystardust";
          repo = "ani-cli";
          rev = "master";
          hash = "sha256-iO0AY3E2MkAimdc/uEaMIIIWawUKbv1ZLTAAbJkyxXs=";
        };

        nativeBuildInputs = with pkgs; [
          makeWrapper
        ];

        installPhase = ''
          mkdir -p $out/bin

          cp ani-cli $out/bin/ani-cli
          chmod +x $out/bin/ani-cli

          wrapProgram $out/bin/ani-cli \
            --prefix PATH : ${
              pkgs.lib.makeBinPath [
                pkgs.curl
                pkgs.gnugrep
                pkgs.gnused
                pkgs.mpv
                pkgs.yt-dlp
                pkgs.ffmpeg
                pkgs.fzf
                pkgs.patch
              ]
            } \
            --set SSL_CERT_FILE "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt" \
            --set CURL_CA_BUNDLE "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"
        '';
      };
    in
    {
      environment.systemPackages = with pkgs; [
        git
        vim
        wget
        comma
        yt-dlp
        ffmpeg

        ani-cli
      ];
    };
}