{
  imports = [
    ./git.nix
    ./git-delta.nix
    ./git-aliases.nix
    ./git-ignores.nix
    ./gh.nix
    ./podman-lima.nix
    ./container-credentials.nix
    ./neovim.nix
    ./packages.nix
    ./shell.nix
    ./ghostty.nix
  ];

  # Backwards compat; don't change this when you change package input. Leave it alone.
  home.stateVersion = "23.11";

  xdg.enable = true;

  home.file = {
    ".config/starship/starship.toml".source              = ../../home/.config/starship/starship.toml;
    ".editorconfig".source                               = ../../home/.editorconfig;
    ".tmux.conf".source                                  = ../../home/.tmux.conf;
    ".config/zsh/plugins/aws.plugin.zsh".source          = ../../home/.zsh/plugins/aws.plugin.zsh;
    ".config/zsh/plugins/lima.plugin.zsh".source         = ../../home/.zsh/plugins/lima.plugin.zsh;
    ".config/zsh/plugins/git-worktree.plugin.zsh".source = ../../home/.zsh/plugins/git-worktree.plugin.zsh;
  };
}
