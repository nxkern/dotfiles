{ ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    shellAliases = {
      btw = "echo I use NixOS, btw";
      rebuild = "sudo nixos-rebuild switch --flake ~/nixos-dotfiles#nxvoid";
      v = "nvim";
      unfetch = "unfetch -pkg=nix";
    };
    history.size = 10000;
    oh-my-zsh = {
      enable = true;
      plugins = [ "git" ];
      theme = "wedisagree";
    };
    initContent = ''
      PROMPT=" $PROMPT"
      nix-create() { 
        local pkg="$1" 
        shift
        nix-shell -p "$pkg" --run "$*"
      }
    '';
  };
}
