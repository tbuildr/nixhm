{inputs, ...}: {
  # NixOS sets graphics drivers up for Nix programs itself. Without `packages`,
  # config.lib.nixGL.wrap returns programs unchanged.
  flake.homeModules.nixgl = {
    config,
    lib,
    ...
  }: {
    targets.genericLinux.nixGL = lib.mkIf (!config.nixhm.isNixOS) {
      packages = inputs.nixGL.packages;
      defaultWrapper = "mesa";
      vulkan.enable = true;
    };
  };
}
