{ pkgs }:
{
    fzf = import ./fzf { inherit pkgs; };
    neovim = import ./neovim { inherit pkgs; };
}
