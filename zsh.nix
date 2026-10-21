{ pkgs, ... }:
let user = "icubevk";
in 
{
  # Ensure zsh is installed for your user
  home.packages = with pkgs; [
    zsh-autosuggestions
    zsh-syntax-highlighting
    eza 
  ];

  programs.zsh = {
    enable = true;

    # Fish-like features
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    # Quality of life options
    history = {
      size = 10000;
      path = "$HOME/.zsh_history";
      ignoreDups = true;
      share = true;
    };

    # Custom aliases
    shellAliases = {
      ll = "eza -la --icons";
      grep = "grep --color=auto";

      nrs = "sudo nixos-rebuild switch /etc/nixos --impure && source ~/.zshrc";
      hrs = "home-manager switch --impure && source ~/.zshrc";

      nfs = "sudo nixos-rebuild switch --flake /etc/nixos#citadel --impure && source ~/.zshrc";
      hfs = "home-manager switch --flake $HOME/.config/home-manager#${user} --impure && source ~/.zshrc";

      nsh = "nix shell nixpkgs#";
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

      # Ctrl + Backspace to delete word backwards
      bindkey '^[[127;5u' backward-kill-word

      # Ctrl + Delete to delete word forwards
      bindkey '^[[3;5~' kill-word

      # Ctrl + Left / Right Arrow to jump words
      bindkey '^[[1;5C' forward-word
      bindkey '^[[1;5D' backward-word

      source "$HOME/.config/home-manager/scripts/zsh-init.sh"
    '';
  };


  # Cross-shell prompt engine for a clean look
  programs.starship = {
    enable = true;
    enableZshIntegration = true;
  };
}