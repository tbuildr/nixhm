# features/host.nix — which kind of system Home Manager is running on
{...}: {
  flake.homeModules.host = {lib, ...}: {
    options.nixhm.isNixOS = lib.mkEnableOption ''
      NixOS paths. Leave off on Fedora Atomic. Programs that come from the system
      are then looked for in /run/current-system instead of /usr and /opt
    '';
  };
}
