{...}: {
  programs.zsh.shellAliases = {
    homecheck = ''echo "Home manager working great"'';

    cat = "bat --paging=never";
    man = "batman";

    ga = "git add -A";
    gc = ''git commit -m "Quick Commit and Push"'';
    gph = "git push origin main";
    gpl = "git pull";
    gs = "git status";
  };
}
