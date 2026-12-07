{ pkgs, ... }:

{
  imports = [ ./common.nix ];

  home.packages = [ pkgs.wl-clipboard ];
}
