{ ... }:

{
  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
    defaultCommand = "fd --type f --strip-cwd-prefix";
    fileWidget.command = "fd --type f --strip-cwd-prefix";
    changeDirWidget.command = "fd --type d --strip-cwd-prefix";
  };
}
