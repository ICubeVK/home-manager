{ pkgs, user, host, ... }:
{
  home.packages = with pkgs; [
    zsh-autosuggestions
    zsh-syntax-highlighting
    eza 
  ];

  programs.zsh = {
    enable = true;

    # Quality of life options
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    history = {
      size = 10000;
      path = "$HOME/.zsh_history";
      ignoreDups = true;
      share = true;
    };

    # Custom aliases
    shellAliases = {
      ls = "eza -h --icons=always";
      grep = "grep --color=auto";

      nrs = "sudo nixos-rebuild switch /etc/nixos --impure && source ~/.zshrc";
      hrs = "home-manager switch --impure && source ~/.zshrc";

      nfs = "sudo nixos-rebuild switch --flake /etc/nixos#${host} --impure && source ~/.zshrc";
      hfs = "home-manager switch --flake $HOME/.config/home-manager#${user} --impure && source ~/.zshrc";

      nsh = "nix shell";
    };

    oh-my-zsh = {
      enable = true;
      plugins = [
        "git"
        "sudo"                 # Press ESC twice to add 'sudo' to previous command
        "docker"
        "extract"              # Universal archive extractor command (`x filename`)
        "colored-man-pages"
        "web-search"
      ];
    };

    # Extra configuration (if you have raw zsh options to add)
    initContent = ''
      # Case-insensitive tab completion
      zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

      # Make word boundaries behave like standard bash/bash-style (stop at slashes, dots, etc.)
      WORDCHARS='*?_-.[]~=/&;!#$%^(){}<>'

      # Ctrl + arrows and Alt + arrows (word movement)
      bindkey '^[[1;5C' forward-word
      bindkey '^[[1;5D' backward-word

      # Ctrl + Backspace / Ctrl + Delete (delete word)
      bindkey '^H' backward-kill-word
      bindkey '^[[3;5~' kill-word

      # Home / End
      bindkey '^[[H' beginning-of-line
      bindkey '^[[F' end-of-line
      bindkey '^[[1~' beginning-of-line
      bindkey '^[[4~' end-of-line

      nix() {
        if [[ "$1" == "develop" ]]; then
          shift
          command nix develop -c "$SHELL" "$@"
        else
          command nix "$@"
        fi
      }

      source "$HOME/.config/home-manager/scripts/zsh-init.sh"
    '';
  };


  # Cross-shell prompt engine for a clean look
  programs.starship = {
    enable = true;
    enableZshIntegration = true;
  };

  # Manage environment variables based on directory context (.envrc)
  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    nix-direnv.enable = true;           # Enables fast caching & GC-root protection for Nix flakes
    config.global.hide_env_diff = true;
  };
}