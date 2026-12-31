# features/umbriel.nix — Umbriel desktop. NixOS only: Fedora doesn't have it
{self, ...}: {
  flake.homeModules.umbriel = {
    config,
    lib,
    ...
  }: let
    umbriel = "/run/current-system/sw/bin/umbriel";
  in {
    config = lib.mkIf config.nixhm.isNixOS {
      xdg.configFile."umbriel" = {
        source = self + /dotfiles/umbriel;
        recursive = true;
      };

      home.activation.validateUmbrielConfig = lib.hm.dag.entryBefore ["writeBoundary"] ''
        if [[ ! -x ${umbriel} ]]; then
          echo "The system's Umbriel is missing at ${umbriel}" >&2
          exit 1
        fi

        echo "Validating Umbriel configuration..."
        ${umbriel} config validate -c "${self}/dotfiles/umbriel/config.toml"
      '';
    };
  };
}
