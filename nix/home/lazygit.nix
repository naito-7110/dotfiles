{ ... }:
{
  programs.lazygit = {
    enable = true;
    settings = {
      git.diffRenderers = [
        { command = "delta --paging=never --dark"; }
      ];
    };
  };
}
