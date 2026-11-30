{
  flake.modules.nixos.shell-zsh = {
    programs.zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestions.enable = true;
    };
  };

  flake.modules.homeManager.shell-zsh = { pkgs, ... }: {
    programs.zsh = {
      enable = true;
      shellAliases = {
        nrs = "sudo nixos-rebuild switch --flake ~/nixos-dotfiles#nixos";
        eflake = "sudo nvim ~/nixos-dotfiles/flake.nix";
        usys = "cd ~/nixos-dotfiles && nix flake update && echo run nrs now && cd -";
        cmod = "cd ~/nixos-dotfiles/modules";
        cdot = "cd ~/nixos-dotfiles/dotfiles";
        ehost = "nvim ~/nixos-dotfiles/modules/hosts/nixos.nix";
      };
      initContent = ''
      if [[ -r "$HOME/.cache/wal/sequences" ]]; then
        cat "$HOME/.cache/wal/sequences"
      fi

        eval "$(${pkgs.starship}/bin/starship init zsh)"
        fastfetch
      '';
    };
    home.sessionVariables = {
      WINEPREFIX = "$HOME/.prefixname";
      WINEARCH = "win64";
      TERMINAL = "kitty";
      EDITOR = "nvim";
      DISPLAY = ":1";
    };
    xdg.terminal-exec.enable = true;
    xdg.terminal-exec.settings.default = ["kitty.desktop"];
  };
}
