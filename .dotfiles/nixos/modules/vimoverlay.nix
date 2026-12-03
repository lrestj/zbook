{ config, pkgs, ... }:

{
  nixpkgs.overlays = [
    (final: prev: {
      vim-full = prev.vim-full.overrideAttrs (oldAttrs: rec {
        version = "master";
        src = pkgs.fetchFromGitHub {
          owner = "vim";
          repo = "vim";
          rev = "master";
          hash = "sha256-8Ds2VqY7AcSubuWS34wzx+AT9oAZ3lLKhEz8j7Y/fxE=";
        };
      });
    })
  ];

  environment.systemPackages = [ pkgs.vim-full ];
}
