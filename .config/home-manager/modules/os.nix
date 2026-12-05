{ config, lib, pkgs, ... }:
let
  cfg = config.rz.base.os;
  renderPackageList = name: packages:
    "${name} = [\n${lib.concatMapStringsSep "\n" (pkg: "    ${builtins.toJSON pkg},") packages}\n]";
in
{
  options.rz.base.os = with lib; {
    enable = mkEnableOption "os";
    packages_path = mkOption {
      default = null;
      type = types.nullOr types.str;
      description = ''
        Path to a file containing packages to install. Each line represent a new package.
      '';
    };
    packages = mkOption {
      default = {};
      type = types.attrsOf (types.submodule {
        options = {
          packages = mkOption {
            type = types.listOf types.str;
            default = [];
          };
          aur_packages = mkOption {
            type = types.listOf types.str;
            default = [];
          };
        };
      });
      description = ''
        Packages to install, grouped by distribution
      '';
    };
  };

  config = lib.mkIf cfg.enable (
    lib.mkMerge [
      {
        home.file.".local/lib/os" = {
          source = config.lib.file.mkOutOfStoreSymlink "${config.rz.base.path}/.local/lib/os";
          recursive = true;
        };
      }

      (lib.mkIf (
        cfg.packages_path != null
        && lib.any (packages: packages != []) (builtins.attrValues cfg.packages)
        ) {
          home.file."os-package-list" = {
            target = cfg.packages_path;
            # Given a dictionary of { distro: { packages: [], aur_packages: [] } },
            # generate the toml string.
            text = lib.concatStringsSep "\n\n" (
              lib.mapAttrsToList (name: distro:
                lib.concatStringsSep "\n" (
                  [ "[${name}]" (renderPackageList "packages" distro.packages) ]
                  ++ lib.optional (name == "arch" && distro.aur_packages != [])
                    (renderPackageList "aur_packages" distro.aur_packages)
                )
              ) cfg.packages
            );
          };
        })
    ]
  );
}

# vim:ts=2:sw=2:expandtab:
