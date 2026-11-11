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
      generation-list = "sudo nix-env --list-generations --profile /nix/var/nix/profiles/system";
      generation-clear = "sudo nix-env --delete-generations +5 --profile /nix/var/nix/profiles/system";
    };
    history.size = 10000;
    oh-my-zsh = {
      enable = true;
      plugins = [ "git" ];
      theme = "wedisagree";
    };
    initContent = ''
      PROMPT=" $PROMPT"
    '';
  };
}
