{ lib, ... }:
{
  options.flake.meta = {
    architectures = lib.mkOption {
      type = lib.types.attrsOf lib.types.str;
      default = {};
      description = "Supported architectures";
    };
    hosts = lib.mkOption {
      type = lib.types.attrsOf lib.types.anything;
      default = {};
      description = "Host configurations";
    };
    users = lib.mkOption {
      type = lib.types.attrsOf lib.types.anything;
      default = {};
      description = "User configurations";
    };
  };
}
