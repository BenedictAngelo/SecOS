{
  config,
  pkgs,
  projectName,
  ...
}:
{
  programs.fish = {
    enable = true;

    shellAliases = {
      homecheck = "echo \"Home manager working great\"";

      cat = "bat --paging=never";
      man = "batman";
      ga = "git add -A";
      gc = ''git commit -m "Quick Commit and Push"'';
      gph = "git push origin main";
      gpl = "git pull";
      gs = "git status";
    };

    shellAbbrs = {
      n = "nvim";
      y = "yazi";
      e = "exit";
      c = "clear";
    };
    shellInit = ''
      function fish_greeting
        fastfetch
      end

      function fish_prompt
        echo ""

        set dir (string replace -r "^$HOME" "~" $PWD)
        echo $dir

        echo "> "
      end
    '';

    functions = {
      gitquick = ''
        git add -A
        git commit -m "nixos: $(date '+%Y-%m-%d %H:%M')"
      '';

      gitfull = ''
        gitquick && git push origin main
      '';

      y = ''
        set tmp (mktemp -t "yazi-cwd.XXXXXX")
        command yazi $argv --cwd-file="$tmp"

        if read -z cwd <"$tmp"; and test -n "$cwd"; and test "$cwd" != "$PWD"
          builtin cd -- "$cwd"
        end

        rm -f -- "$tmp"
      '';
      update = ''
        pushd "$HOME/${projectName}" >/dev/null
        gitquick
        if nix flake update
          echo "✅ Update successful"
        else
          echo "❌ Update failed"
        end

        popd >/dev/null
      '';

      home-rebuild = ''
        set -l host (hostname)

        pushd "$HOME/${projectName}" >/dev/null

        gitquick

        if home-manager switch --flake ".#$host"
          echo "✅ Home rebuild successful"
          gitfull
        else
          echo "❌ Home rebuild failed, not pushing"
        end

        popd >/dev/null
      '';

      test-rebuild = ''
        set -l host (hostname)
        set -l result 1

        pushd "$HOME/${projectName}" >/dev/null

        gitquick

        if sudo nixos-rebuild test --flake ".#$host"
          echo "✅ Test rebuild successful (not set as boot default)"
          set result 0
        else
          echo "❌ Test rebuild failed"
        end

        popd >/dev/null
        return $result
      '';

      rebuild = ''
        set -l host (hostname)
        set -l result 1

        pushd "$HOME/${projectName}" >/dev/null

        gitquick

        if sudo nixos-rebuild switch --flake ".#$host"
          echo "✅ Rebuild successful"
          gitfull
          set result 0
        else
          echo "❌ Rebuild failed, not pushing"
        end

        popd >/dev/null
        return $result
      '';

      upgrade = ''
        update
        rebuild
        git push origin main
      '';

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

    # Environment variables
    interactiveShellInit = ''

      # PATH (Nix-safe way)
      fish_add_path $HOME/.cargo/bin

    '';
  };
}
