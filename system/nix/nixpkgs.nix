{
  lib,
  inputs,
  pkgs,
  ...
}:
{
  nixpkgs = {
    overlays = [
      # (final: prev: {
      #   kdePackages = prev.kdePackages.overrideScope (
      #     selfx: prevx: {
      #       kdeconnect-kde = prevx.kdeconnect-kde.overrideAttrs (oldAttrs: {
      #         cmakeFlags = oldAttrs.cmakeFlags ++ [
      #           "-DMDNS_ENABLED=OFF"
      #         ];
      #       });
      #     }
      #   );
      # roslyn-ls = inputs.nixpkgs-old-roslyn-ls.legacyPackages.${prev.system}.roslyn-ls;
      # })
      (final: prev: {
        # FIX: get rid of `NO_RESULT_CALLBACK_FOUND` error
        taplo = prev.taplo.overrideAttrs (
          finalAttrs: oldAttrs: {
            version = "0.10.0";

            src = final.fetchFromGitHub {
              owner = "tamasfe";
              repo = "taplo";
              rev = "b673b44df2773db8673a00df2e7654b769f7fde7";
              hash = "sha256-z+B0f6+PfLgEWeJodQ9xfzf1cuPPwZFfy/epPCiC4eU=";
            };

            patches = [ ];

            cargoDeps = final.rustPlatform.fetchCargoVendor {
              inherit (finalAttrs) src patches;
              hash = "sha256-9BF+S3QrPtbuWKEbEtqNq1dBAy7l1LDK/aMWL54TcmY=";
            };
          }
        );

        # FIX: rofi memory leak when mode switch
        rofi-unwrapped = prev.rofi-unwrapped.overrideAttrs (oldAttrs: {
          patches = [
            ./rofi.patch
          ];
        });

        # TODO: remove when upstream updates
        neovim-unwrapped = prev.neovim-unwrapped.overrideAttrs (
          finalAttrs: oldAttrs:
          let
            cSrc = final.fetchurl {
              url = "https://github.com/tree-sitter-grammars/tree-sitter-c/archive/v0.24.3.tar.gz";
              hash = "sha256-XfwmKZdUv+wo/JHbiAoWsyxnviju9ygiKXi1rpI6APc=";
            };
            diffSrc = final.fetchurl {
              url = "https://github.com/tree-sitter-grammars/tree-sitter-diff/archive/v0.2.0.tar.gz";
              hash = "sha256-YJL3/RHhhtltPBMP2+jQPPxCbunMYs9KIRJXGxsDcuY=";
            };
            vimdocSrc = final.fetchurl {
              url = "https://github.com/neovim/tree-sitter-vimdoc/archive/v4.3.0.tar.gz";
              hash = "sha256-TEYRmr+G/LKbxmh465o3ZmqTZYl2m+ordjCM0hGd+vU=";
            };
            markdownSrc = final.fetchurl {
              url = "https://github.com/tree-sitter-grammars/tree-sitter-markdown/archive/v0.5.4.tar.gz";
              hash = "sha256-SBziwcznsRMLyEVcGGBSvQ+kYfH/SIZmmUxqPaf8oqw=";
            };
          in
          {
            version = "0.13.0";
            src = final.fetchFromGitHub {
              owner = "neovim";
              repo = "neovim";
              tag = "v${finalAttrs.version}";
              hash = "sha256-eV7Ur/mQdD7X5rk3MNDKn+If/b/e72tuX1P+AM25z6I=";
            };

            postInstall = (oldAttrs.postInstall or "") + ''
              ln -s org.neovim.nvim.desktop $out/share/applications/nvim.desktop
            '';

            treesitter-parsers = oldAttrs.treesitter-parsers // {
              c = oldAttrs.treesitter-parsers.c.overrideAttrs { src = cSrc; };
              diff = final.tree-sitter.buildGrammar {
                src = diffSrc;
                version = "neovim-${finalAttrs.version}";
                language = "diff";
              };
              vimdoc = oldAttrs.treesitter-parsers.vimdoc.overrideAttrs { src = vimdocSrc; };
              markdown = oldAttrs.treesitter-parsers.markdown.overrideAttrs { src = markdownSrc; };
              markdown_inline = oldAttrs.treesitter-parsers.markdown_inline.overrideAttrs {
                src = markdownSrc;
              };
            };
          }
        );

        #
      })
    ];
    config = {
      allowUnfree = true;
      permittedInsecurePackages = [ ];
    };
  };
}
