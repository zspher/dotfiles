{ pkgs, config, ... }:
{
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };
  # NOTE: use the ff. to load stdlib.sh for lsp autocomplete
  # # shellcheck disable=SC1090
  # # shellcheck source=~/.config/direnv/stdlib.sh
  # . /dev/null
  xdg.configFile."direnv/stdlib.sh".source = pkgs.runCommand "direnv-stdlib.sh" { } ''
    ${config.programs.direnv.package}/bin/direnv stdlib > $out
  '';
}
