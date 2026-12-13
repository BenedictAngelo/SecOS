{ projectName, ... }:

{
  programs.zsh.initContent = ''
    # ---------------------------------------------
    # Git shortcuts
    # ---------------------------------------------

    gitquick() {
      git add -A
      git commit -m "nixos: $(date '+%Y-%m-%d %H:%M')"
    }

    gitfull() {
      gitquick && git push origin main
    }

    # ---------------------------------------------
    # Yazi directory switching
    # ---------------------------------------------

    y() {
      local tmp cwd yazi_status

      tmp=$(mktemp -t "yazi-cwd.XXXXXX") || return 1

      command yazi "$@" --cwd-file="$tmp"
      yazi_status=$?

      if [[ -r "$tmp" ]]; then
        IFS= read -r cwd < "$tmp"

        if [[ -n "$cwd" && "$cwd" != "$PWD" ]]; then
          builtin cd -- "$cwd"
        fi
      fi

      rm -f -- "$tmp"
      return $yazi_status
    }

    # ---------------------------------------------
    # Update Nix flake
    # ---------------------------------------------

    update() {
      pushd "$HOME/${projectName}" > /dev/null || return 1

      gitquick

      if nix flake update; then
        echo "✅ Update successful"
      else
        echo "❌ Update failed"
      fi

      popd > /dev/null
    }

    # ---------------------------------------------
    # Home Manager rebuild
    # ---------------------------------------------

    home-rebuild() {
      local HOST
      HOST=$(hostname)

      pushd "$HOME/${projectName}" > /dev/null || return 1

      gitquick

      if home-manager switch --flake ".#$HOST"; then
        echo "✅ Home rebuild successful"
        gitfull
      else
        echo "❌ Home rebuild failed, not pushing"
      fi

      popd > /dev/null
    }

    # ---------------------------------------------
    # NixOS test rebuild (dry build)
    # ---------------------------------------------

    test-rebuild() {
      local HOST
      HOST=$(hostname)

      pushd "$HOME/${projectName}" > /dev/null || return 1

      echo "🔍 Testing NixOS configuration for: $HOST"

      if sudo nixos-rebuild dry-build --flake ".#$HOST"; then
        echo "✅ Configuration test successful"
      else
        echo "❌ Configuration test failed"
      fi

      popd > /dev/null
    }

    # ---------------------------------------------
    # NixOS rebuild
    # ---------------------------------------------

    rebuild() {
      local HOST
      HOST=$(hostname)

      pushd "$HOME/${projectName}" > /dev/null || return 1

      gitquick

      if sudo nixos-rebuild switch --flake ".#$HOST"; then
        echo "✅ Rebuild successful"
        gitfull
      else
        echo "❌ Rebuild failed, not pushing"
      fi

      popd > /dev/null
    }

    # ---------------------------------------------
    # Combined upgrade
    # ---------------------------------------------

    upgrade() {
      update
      rebuild
      git push origin main
    }

    # ---------------------------------------------
    # Garbage collection
    # ---------------------------------------------

    clean() {
      sudo nix-collect-garbage -d --delete-older-than 3d
      nix-collect-garbage -d --delete-older-than 3d
    }

    # ---------------------------------------------
    # Store optimization
    # ---------------------------------------------

    optimise() {
      nix store gc &&
      nix store optimise &&
      sudo nix store optimise
    }

    # ---------------------------------------------
    # Full cleanup
    # ---------------------------------------------

    fullclean() {
      clean && optimise
    }
  '';
}
