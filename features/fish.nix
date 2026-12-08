# features/fish.nix — fish only
{...}: {
  flake.homeModules.fish = {
    config,
    lib,
    pkgs,
    ...
  }: let
    cfg = config.nixhm.shell;
  in {
    programs.fish = {
      enable = true;
      plugins = [
        {
          name = "tide";
          src = pkgs.fishPlugins.tide.src;
        }
      ];

      shellAbbrs = cfg.abbreviations;

      shellInit = ''
        set -gx HOME (readlink -f $HOME)
      '';

      interactiveShellInit = ''
        set fish_greeting
        set -g fish_color_normal normal

        for cmd in ${lib.escapeShellArgs cfg.dumbTermWrapped}
            function $cmd
                env TERM=dumb command (status current-function) $argv
            end
        end

        # No logo inside Herdr or in narrow terminals (see bash.nix)
        if set -q HC_TERMINAL_SOCKET; or test $COLUMNS -lt 100
            fastfetch --logo none
        else
            fastfetch
        end
        echo
      '';
    };

    programs.zoxide.enableFishIntegration = true;
  };
}
