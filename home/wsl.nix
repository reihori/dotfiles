{ pkgs, ... }:

{
  imports = [ ./common.nix ];

  home.username = "reihori";
  home.homeDirectory = "/home/reihori";
}
