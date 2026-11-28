{
  config,
  lib,
}:

let
  cfg = config.shell.git;
in
{
  config = lib.mkIf cfg {
    programs.git = {
      enable = true;
      ignores = [
        ".DS_Store"
        "*.swp"
        "*.swo"
        "*.swm"
        "*.swu"
        "node_modules/"
        ".env"
      ];
      settings = {
        alias = {
          "a" = "add";
          "br" = "branch";
          "c" = "commit";
          "co" = "checkout";
          "d" = "diff";
          "h" = "log --oneline";
          "p" = "push";
          "pp" = "pull";
          "r" = "restore";
          "s" = "status";
          "ss" = "status --short";
          "sw" = "switch";
        };
        core = {
          editor = "nvim";
          pager = "bat -p";
        };
        pull = {
          rebase = true;
        };
        push = {
          autoSetupRemote = true;
        };
        user = {
          name = "rchouraqui";
          email = "raphaelchouraqui92@gmail.com";
        };
      };
    };
  };
}
