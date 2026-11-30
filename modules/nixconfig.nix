{
  nix.nixPath = [
    "nixos-config=/home/lune/.config/nixos/configuration.nix"
	  "nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos"
	  "/nix/var/nix/profiles/per-user/root/channels"
  ];
  
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" "pipe-operators" ];
    allow-import-from-derivation = false;
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
  };

  documentation.nixos.enable = false;

  nixpkgs.config.allowUnfree = true;

  # remember: do not touch
  system.stateVersion = "26.05";
}
