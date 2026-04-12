{ pkgs, ... }:
{
  programs.neovim = {
    enable = true;
    plugins = with pkgs.vimPlugins; [
      (nvim-treesitter.withPlugins (
        p: with p; [
          go
          lua
          vim
          c 
          javascript

        ]
      ))
    ];
  };
}
