# DBeaver Community from the pinned nixpkgs, bumped to a newer upstream
# release only while the pin lags behind. Once the pin reaches minVersion,
# the stock package is used and this override goes dormant.
{
  flake.homeModules.dbeaver =
    { pkgs, lib, ... }:
    let
      minVersion = "26.3.0";
      # Hash verified against the upstream GitHub release tarball and
      # matches nixpkgs-unstable's dbeaver-bin 26.3.0.
      minHash = "sha256-PQZTpK+/D/x+eSfqeT8aWa+yRcSHArXbdXuD/ZY6AtU=";

      dbeaver =
        if lib.versionOlder pkgs.dbeaver-bin.version minVersion then
          # 26.3 requires Java 25; older pins wrap it with openjdk21.
          (pkgs.dbeaver-bin.override {
            openjdk21 = pkgs.openjdk25;
          }).overrideAttrs
          (old: {
            version = minVersion;
            src = pkgs.fetchurl {
              url = "https://github.com/dbeaver/dbeaver/releases/download/${minVersion}/dbeaver-ce-${minVersion}-linux-x86_64.tar.gz";
              hash = minHash;
            };
          })
        else
          pkgs.dbeaver-bin;
    in
    {
      home.packages = [ dbeaver ];
    };
}
