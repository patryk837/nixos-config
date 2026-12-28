# zsh + starship + fuzzy finding, ported from my macOS terminal setup.
{ config, pkgs, lib, ... }:

{
  users.users.neria.shell = pkgs.zsh;

  programs.zsh = {
    enable = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;

    interactiveShellInit = ''
      eval "$(${pkgs.starship}/bin/starship init zsh)"

      # Ctrl+Left/Right word motion
      bindkey '^[[1;5C' forward-word
      bindkey '^[[1;5D' backward-word

      source ${pkgs.fzf}/share/fzf/key-bindings.zsh
      source ${pkgs.fzf}/share/fzf/completion.zsh
      export FZF_DEFAULT_OPTS="
        --color=bg+:#33658A,bg:-1,hl:#FCA17D,hl+:#FCA17D
        --color=info:#9A348E,prompt:#DA627D,pointer:#86BBD8
        --color=marker:#86BBD8,spinner:#86BBD8,header:#86BBD8
        --height 40% --layout=reverse --border
      "

      export BAT_THEME="TwoDark"
      alias cat='bat --paging=never'

      ${pkgs.fastfetch}/bin/fastfetch
    '';
  };

  programs.starship.enable = true;

  environment.systemPackages = [ pkgs.fzf pkgs.bat ];

  # powerline glyphs in the prompt and terminal need a nerd font
  fonts.packages = [ pkgs.nerd-fonts.caskaydia-cove ];
}
