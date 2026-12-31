{
  inputs,
  moduleWithSystem,
  self,
  ...
}: let
  # configs/fastfetch/config.json is the single source of truth for layout
  # and the Matrix colour scheme (display.constants $3–$14).
  fastfetchSettings = builtins.fromJSON (
    builtins.readFile (
      self + /configs/fastfetch/config.json
    )
  );

  # NixOS has no /usr/share logo and no rpm-ostree, so use Fastfetch's own
  # snowflake in Matrix greens and show the system generation instead.
  nixosSettings =
    fastfetchSettings
    // {
      logo = {
        type = "builtin";
        source = "nixos";
        color = {
          "1" = "38;2;0;255;65";
          "2" = "38;2;0;143;17";
          "3" = "38;2;0;255;65";
          "4" = "38;2;0;143;17";
          "5" = "38;2;0;255;65";
          "6" = "38;2;0;143;17";
        };
        inherit (fastfetchSettings.logo) padding;
      };
      modules =
        map (
          m:
            if m.type == "command"
            then
              m
              // {
                key = builtins.replaceStrings ["Image"] ["Generation"] m.key;
                text = ''
                  link=/nix/var/nix/profiles/system
                  gen=$(readlink "$link")
                  gen=''${gen#system-}
                  echo "''${gen%-link}, built $(date -d "@$(stat -c %Y "$link")" +%d-%b-%Y)"
                '';
              }
            else m
        )
        fastfetchSettings.modules;
    };
in {
  # Install the wrapped Fastfetch package for the current system.
  flake.homeModules.fastfetch = moduleWithSystem (
    {self', ...}: {config, ...}: {
      home.packages = [
        (
          if config.nixhm.isNixOS
          then self'.packages.fastfetch-nixos
          else self'.packages.fastfetch
        )
      ];
    }
  );

  # Build Fastfetch with its configuration embedded in the package.
  perSystem = {pkgs, ...}: {
    packages.fastfetch = inputs.wrappers.wrappers.fastfetch.wrap {
      inherit pkgs;

      settings = fastfetchSettings;
    };

    packages.fastfetch-nixos = inputs.wrappers.wrappers.fastfetch.wrap {
      inherit pkgs;

      settings = nixosSettings;
    };
  };
}
