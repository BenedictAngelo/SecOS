# Single source of truth for helper commands and aliases.
#
# Every entry in `scripts` becomes a real executable on PATH, so bash, zsh and
# fish all run it the same way. To add a new command, add one entry below and
# rebuild. Nothing else needs to change in any shell module.
{
  lib,
  pkgs,
  projectName,
  ...
}:
let
  # ---------------------------------------------------------------------------
  # Aliases shared by fish and zsh (defined once here)
  # ---------------------------------------------------------------------------
  aliases = {
    homecheck = ''echo "Home manager working great"'';

    cat = "bat --paging=never";
    man = "batman";
    ga = "git add -A";
    gc = ''git commit -m "Quick Commit and Push"'';
    gph = "git push origin main";
    gpl = "git pull";
    gs = "git status";
  };

  # ---------------------------------------------------------------------------
  # Helper: run a script from the project root, with $HOST set
  # ---------------------------------------------------------------------------
  inProject = body: ''
    PROJECT_DIR="$HOME/${projectName}"
    cd "$PROJECT_DIR" || { echo "❌ Cannot find $PROJECT_DIR"; exit 1; }
    HOST=$(hostname)

    ${body}
  '';

  # ---------------------------------------------------------------------------
  # Scripts: name = bash body
  # ---------------------------------------------------------------------------
  scripts = {
    # Git shortcuts (work in whatever directory you run them from)
    gitquick = ''
      git add -A
      if git diff --cached --quiet; then
        echo "Nothing new to commit"
      else
        git commit -m "nixos: $(date '+%Y-%m-%d %H:%M')"
        echo "Default commit message used, please edit and push manually if you want something more descriptive"
      fi
    '';

    gitfull = ''
      gitquick && git push origin main
    '';

    # Update flake inputs
    update = inProject ''
      gitquick

      if nix flake update; then
        echo "✅ Update successful"
      else
        echo "❌ Update failed"
        exit 1
      fi
    '';

    # Home Manager rebuild
    home-rebuild = inProject ''
      gitquick

      if home-manager switch --flake ".#$HOST"; then
        echo "✅ Home rebuild successful"
        gitfull
      else
        echo "❌ Home rebuild failed, not pushing"
        exit 1
      fi
    '';

    # NixOS test rebuild (activates, but is not the boot default)
    test-rebuild = inProject ''
      gitquick

      if sudo nixos-rebuild test --flake ".#$HOST"; then
        echo "✅ Test rebuild successful (not set as boot default)"
      else
        echo "❌ Test rebuild failed"
        exit 1
      fi
    '';

    # NixOS rebuild
    rebuild = inProject ''
      gitquick

      if sudo nixos-rebuild switch --flake ".#$HOST"; then
        echo "✅ Rebuild successful"
        gitfull
      else
        echo "❌ Rebuild failed, not pushing"
        exit 1
      fi
    '';

    # Update, then rebuild only if the update worked
    upgrade = ''
      update && rebuild
    '';

    # Garbage collection and store optimisation
    clean = ''
      sudo nix-collect-garbage -d --delete-older-than 3d
      nix-collect-garbage -d --delete-older-than 3d
    '';

    optimise = ''
      nix store gc && nix store optimise && sudo nix store optimise
    '';

    fullclean = ''
      clean && optimise
    '';
  };
in
{
  home.packages = lib.mapAttrsToList (name: body: pkgs.writeShellScriptBin name body) scripts;

  programs.fish.shellAliases = aliases;
  programs.zsh.shellAliases = aliases;
}
