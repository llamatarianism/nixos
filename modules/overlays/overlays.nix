{ config, pkgs, inputs, ... }:
{
  nixpkgs.overlays = [
    (final: prev: {
      microfetch =  (final.callPackage "${inputs.microfetch}/nix/package.nix" { }).overrideAttrs (old: {
        patches = (old.patches or []) ++ [ ./microfetch.patch ];
      });
      nsxiv = prev.nsxiv.overrideAttrs (old: {
        src = inputs.nsxiv;
        patches = (old.patches or []) ++ [ ./nsxiv.patch ];
      });
    })
  ];
}
