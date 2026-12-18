{ pkgs, pkgs-unstable, ... }:
let
  unstable = pkgs-unstable;
in {
  home.packages = with pkgs; [
    age
    cmatrix
    htop
    ipcalc

    jq
    yq-go

    rsync
    ripgrep
    sops
    tmux
    tree
    viddy
    wireguard-tools

    pyenv
    nodejs
    go
    rustup

    curl
    less
    glow
    certigo
    step-cli

    dust

    awscli2
    google-cloud-sdk

    # ansible-language-server
    # ansible-lint

    # GNU tools
    gnugrep
    gnused
    gnutar
    coreutils

    # Podman tools (Docker replacement)
    podman
    podman-compose
    crane
    skopeo
    dive

    # Kubernetes tools
    kind
    kustomize
    kubectl
    kubectx
    kubectl-neat
    kubernetes-helm
    cilium-cli

    # foundry
  ] ++ [
    unstable.neovim
    unstable.tree-sitter
    unstable.fluxcd
    unstable.lima

    # 🤖🤖🤖
    unstable.claude-code
      # unstable.opencode -- installed with npm
    unstable.github-copilot-cli
  ];
}
