{ pkgs, ... }:
{

  home.packages = with pkgs; [
    intellij-idea
  ];

  xdg.configFile."ideavim/ideavimrc".text = ''
    set clipboard+=unnamedplus
  '';
}
