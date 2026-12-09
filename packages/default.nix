{
  inputs,
  lib,
  ...
}:
{
  perSystem =
    {
      pkgs,
      system,
      ...
    }:
    {
      _module.args.pkgs = import inputs.nixpkgs {
        inherit system;
        inherit
          ((import ../system/nix/nixpkgs.nix {
            inherit
              inputs
              lib
              pkgs
              ;
          }).nixpkgs
          )
          overlays
          config
          ;
      };
      packages = rec {
        csharp-tools = pkgs.callPackage ./csharp-tools { ms-dotnettools = ms-dotnettools; };
        cssmodules-language-server = pkgs.callPackage ./cssmodules-language-server { }; # unused
        django-language-server = pkgs.callPackage ./django-language-server { };
        django-template-lsp = pkgs.callPackage ./django-template-lsp { };
        lemminx-maven-ext = pkgs.callPackage ./lemminx-maven-ext { };
        libtexprintf = pkgs.callPackage ./libtexprintf { };
        ms-dotnettools = pkgs.callPackage ./ms-dotnettools.csharp { };
        msbuild-project-tools-server = pkgs.callPackage ./msbuild-project-tools-server { };
        netpad = pkgs.callPackage ./netpad { }; # unused
        odin4 = pkgs.callPackage ./odin4 { }; # unused
        sddm-corners-theme = pkgs.callPackage ./sddm-corners-theme { };
        shrinkpdf = pkgs.callPackage ./shrinkpdf { };
        sqlpackage = pkgs.callPackage ./sqlpackage { }; # locked for now
        gradle-language-server = pkgs.callPackage ./gradle-language-server { };
      };
    };
}
