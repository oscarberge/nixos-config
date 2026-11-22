{
  description = "Oscar Berge NixOS config";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";

      mkHost =
        hostname:
        nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [ ./hosts/${hostname} ];
        };
    in
    {
      nixosConfigurations = nixpkgs.lib.genAttrs [ "thinkpad" "zenith" ] mkHost;
    };
}
