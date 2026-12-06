{ config, ... }:
{
  # Keep Lua and lazy-lock.json writable while editing through ~/.config/nvim.
  xdg.configFile."nvim".source = config.lib.file.mkOutOfStoreSymlink
    "${config.home.homeDirectory}/dotfiles/home/.config/nvim";
}
