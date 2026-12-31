{...}: {
  flake.homeModules.cli-tools = {
    config,
    pkgs,
    ...
  }: {
    home.packages = with pkgs; [
      _7zz
      age
      age-plugin-yubikey
      bat
      butane
      dnsutils # dig
      eza
      fd
      file
      gdu # what is using the disk
      gitleaks
      # Herdr desktop app, wrapped with nixGL for GPU access on non-NixOS.
      (config.lib.nixGL.wrap herdr-desktop)
      huggingface-cli
      jq
      lazydocker
      kind
      kubectl
      kubernetes-helm
      k9s
      nodejs_24
      nmap
      passage
      rclone
      ripgrep
      shellcheck
      swappy
      tmux
      unzip
      uv
      wtype
      zip
    ];
  };
}
