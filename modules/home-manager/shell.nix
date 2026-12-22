{ config, ... }:
{
  home.sessionPath = [
    "$HOME/.local/bin"
    "$HOME/go/bin"
    "$HOME/.cargo/bin"
    "/opt/homebrew/bin"
    "$HOME/.config/.foundry/bin"
    "$HOME/.pi/agent/bin"
  ];

  home.sessionVariables = {
    PAGER = "less";
    CLICOLOR = 1;
    EDITOR = "nvim";
    SSH_AUTH_SOCK = "$HOME/.1password/agent.sock";
    # Move this variable to anything with ansible
    OBJC_DISABLE_INITIALIZE_FORK_SAFETY = "YES"; # https://github.com/ansible/ansible/issues/76322
    DIRENV_WARN_TIMEOUT = "1m";
    DIRENV_LOG_FORMAT = "";

    # Silence podman-compose's noisy warning banner
    PODMAN_COMPOSE_WARNING_LOGS = "false";

    RUSTUP_HOME = "$HOME/.rustup";
    CARGO_HOME = "$HOME/.cargo";
  };

  # Sets NH_DARWIN_FLAKE so `nh darwin switch` needs no --flake argument.
  # clean.enable is deliberately off: the home-manager module passes
  # clean.extraArgs to launchd as a single argv element, so anything longer
  # than one token breaks, and nh's defaults (--keep 1) would leave no
  # rollback. Use the nixclean alias instead.
  programs.nh = {
    enable = true;
    darwinFlake = "$HOME/dotfiles";
  };

  programs.atuin.enable = true;
  programs.atuin.enableZshIntegration = true;
  programs.atuin.settings = {
    style = "compact";
    inline_height = 26;

    # Filter out trivial/frequent commands
    history_filter = [
      "^ls$"
      "^ll$"
      "^la$"
      "^l$"
      "^cd$"
      "^cd ..$"
      "^clear$"
      "^pwd$"
      "^exit$"
      "^gst$"        # git status alias
      "^vi$"         # vi without arguments
      "^cat$"        # cat without arguments
      "^which "
      "^echo \\$"    # echo $VAR commands
      "^alias$"
      "^alias "
      "^history"
      "^env$"
      "^type "
      "^fg$"
      "^bg$"
      "^jobs$"
    ];

    # Other useful settings
    search_mode = "fuzzy";
    filter_mode = "global";
    show_preview = true;
    store_failed = true;
    secrets_filter = true;
  };

  programs.bat.enable = true;

  programs.direnv = {
    config.global.hide_env_diff = true;
    # Review each project's .envrc with `direnv allow`, including updates.
    enable = true;
    enableZshIntegration = true;
    nix-direnv.enable = true;
  };
  programs.direnv.silent = true;

  programs.fzf.enable = true;
  programs.fzf.enableZshIntegration = true;
  programs.fzf.historyWidget.zsh.command = ""; # Atuin owns Ctrl-R.

  programs.eza.enable = true;
  programs.eza.icons = "auto";
  programs.eza.extraOptions = [
    "--group-directories-first"
  ];

  programs.zsh.enable = true;
  # Keep zsh dotfiles under the XDG config dir (~/.config/zsh). home-manager
  # writes a ~/.zshenv bootstrap that points ZDOTDIR here, so login shells
  # still find the config.
  programs.zsh.dotDir = "${config.xdg.configHome}/zsh";
  programs.zsh.enableCompletion = true;
  programs.zsh.syntaxHighlighting.enable = true;
  programs.zsh.autosuggestion.enable = true;
  programs.zsh.shellAliases = {

    # 1password
    sops = "op run -- sops";
    aws = "op run -- aws";
    gh = "op run -- gh";

    ts = "tailscale";

    # nix
    nixswitch = "nh darwin switch";
    nixup = "nh darwin switch --update";
    nixclean = "nh clean all --keep 5 --keep-since 30d --ask";

    # Misc aliases
    vi = "nvim";
    flushdns = "sudo dscacheutil -flushcache;sudo killall -HUP mDNSResponder;say cache flushed";
    uuid = "python3 -c 'import sys,uuid; sys.stdout.write(uuid.uuid4().hex)' | pbcopy && pbpaste && echo";
    zreload = "exec /bin/zsh -l";

    ag = "rg";
    gs = ""; # Alias gs so ghostscript doesn't get invoked

    u = "sudo softwareupdate --install --all";
    k = "kubectl";
    kc = "kubectx";
    kn = "kubens";

    gst = "git status";

    # Docker -> Podman
    docker = "podman";
    docker-compose = "podman-compose";

    # gnu rust replacements
    cat = "bat --style=plain --no-pager";
    watch = "viddy ";
    du = "dust";
  };

  programs.zsh.initContent = ''
    # macOS defaults to 256 open files. The shared ssh ControlMaster for the
    # fleet jump host needs ~2.5 fds per tunnelled host, so Ansible runs over
    # ~100 hosts exhaust it and later hosts fail to connect.
    ulimit -n 10240 2>/dev/null

    # `op signin` is only needed when the 1Password desktop-app integration
    # is unavailable (e.g. over SSH). Locally, `op run`, op-ssh-sign and the
    # credential helper all authenticate via the app, so skip the prompt
    # there — it otherwise blocks every new shell while 1Password is locked.
    if [[ -o interactive && -n "$SSH_CONNECTION" ]] && command -v op >/dev/null; then
      eval "$(op signin)"
    fi
    [ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

    source $ZDOTDIR/plugins/aws.plugin.zsh
    source $ZDOTDIR/plugins/lima.plugin.zsh
    source $ZDOTDIR/plugins/git-worktree.plugin.zsh

    # pyenv binary comes from Nix; shims/versions still live in ~/.pyenv
    eval "$(pyenv init -)"
  '';

  programs.starship.enable = true;
  programs.starship.enableZshIntegration = true;
  programs.starship.configPath = "$HOME/.config/starship/starship.toml";
}
