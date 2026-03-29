{
  description = "Home Assistant in Docker via Nix";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.05";
  };

  outputs = { self, nixpkgs }: let
    pkgs = import nixpkgs { system = "x86_64-linux"; };
    haImage = pkgs.dockerTools.pullImage {
      imageName = "homeassistant/home-assistant";
      imageDigest = "sha256:572a5d030f652e9ef6c6d4f6631169af83eb3b739c9b4b3965669f5e9d9f3858";
      sha256 = null;
    };
    haConfig = import ./config/default.nix { inherit pkgs; };
  in {
    packages.x86_64-linux = {
      homeassistantImage = pkgs.dockerTools.buildImage {
        name = "homeassistant-nix";
        fromImage = haImage;
        config = {
          Cmd = [ "python" "-m" "homeassistant" "--config" "/config" ];
          Volumes = { "/config" = {}; };
          ExposedPorts = { "8123/tcp" = {}; };
        };
      };

      homeassistantConfig = haConfig;
    };
  };
}