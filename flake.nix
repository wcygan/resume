{
  description = "Will Cygan's one-page Typst resume";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      systems = [
        "aarch64-darwin"
        "x86_64-darwin"
        "aarch64-linux"
        "x86_64-linux"
      ];
      forAllSystems =
        f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      packages = forAllSystems (
        pkgs:
        let
          resumeSrc = pkgs.lib.fileset.toSource {
            root = ./.;
            fileset = pkgs.lib.fileset.unions [
              ./will_cygan_resume.typ
              ./template.typ
              ./will_cygan_resume-data.json
              ./fonts/source-sans-3
            ];
          };
        in
        {
          default = pkgs.stdenvNoCC.mkDerivation {
            name = "will-cygan-resume";
            src = resumeSrc;

            nativeBuildInputs = [ pkgs.typst ];

            buildPhase = ''
              runHook preBuild
              typst compile \
                --root . \
                --font-path fonts/source-sans-3 \
                --ignore-system-fonts \
                --pdf-standard ua-1 \
                will_cygan_resume.typ \
                will_cygan_resume.pdf
              runHook postBuild
            '';

            installPhase = ''
              runHook preInstall
              install -Dm644 will_cygan_resume.pdf "$out/will_cygan_resume.pdf"
              runHook postInstall
            '';
          };
        }
      );

      checks = forAllSystems (
        pkgs:
        let
          resume = self.packages.${pkgs.stdenv.hostPlatform.system}.default;
        in
        {
          default = pkgs.runCommand "check-will-cygan-resume" {
            nativeBuildInputs = [
              pkgs.poppler-utils
              pkgs.gnugrep
              pkgs.gawk
            ];
          } ''
            pdf="${resume}/will_cygan_resume.pdf"

            pages="$(pdfinfo "$pdf" | awk '/^Pages:/ { print $2 }')"
            if [ "$pages" != "1" ]; then
              echo "FAIL: expected 1 page, got $pages" >&2
              exit 1
            fi

            text="$(pdftotext -layout "$pdf" -)"
            if [ -z "$text" ]; then
              echo "FAIL: pdftotext produced empty output" >&2
              exit 1
            fi

            if printf '%s' "$text" | grep -qF "$(printf '\xef\xbf\xbd')"; then
              echo "FAIL: replacement character (U+FFFD) found in extracted text" >&2
              exit 1
            fi

            for section in EXPERIENCE PROJECTS EDUCATION SKILLS; do
              if ! printf '%s' "$text" | grep -q "^$section$"; then
                echo "FAIL: missing section header '$section'" >&2
                exit 1
              fi
            done

            echo "PASS: 1 page, clean text extraction, all sections present."
            touch "$out"
          '';
        }
      );

      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShellNoCC {
          packages = [
            pkgs.just
            pkgs.poppler-utils
            pkgs.typst
          ];
        };
      });
    };
}
