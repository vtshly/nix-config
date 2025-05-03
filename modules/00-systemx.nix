{ inputs, ... }:
let
  darwin-aarch64 = "aarch64-darwin";
  linux = "x86_64-linux";
  linux-aarch64 = "aarch64-linux";
in
{
  systems = [
    darwin-aarch64
    linux
    linux-aarch64
  ];

  flake.meta.architectures = {
    inherit darwin-aarch64 linux linux-aarch64;
  };
}
