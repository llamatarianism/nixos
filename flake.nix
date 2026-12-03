{
  outputs = { self }: 
  let
    inputs = import ./.tack;
    lib = inputs.nixpkgs.lib;
    importTree = import ./import-tree.nix { inherit lib; };
  in
  {
    nixosConfigurations.nixos = lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = [
        inputs.bootvine.nixosModules.default
        inputs.hjem.nixosModules.default
        inputs.nvf.nixosModules.default
	    ]
      ++ importTree ./modules;
    };
  };
}
