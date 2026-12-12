{ ... }:
{
  programs.opencode = {
    enable = true;
    settings = {
      "model" = "opencode-go/kimi-k3.1-pro";
      agents = {
        build.model = "opencode-go/deepseek-v4.1-flash";
        plan.model = "opencode-go/kimi-k3.1-pro";
        general.model = "opencode-go/deepseek-v4.1-flash";
        explore.model = "opencode-go/deepseek-v4.1-flash";
      };
    };
    cli = {
      session.grouping = "none";
    };
    validateFiles.config = true;
    validateFiles.cli = true;
  };
  catppuccin.opencode.enable = true;
}
