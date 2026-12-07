{ pkgs, ... }:

{
  imports = [ ./common.nix ];

  home.username = "reihori";
  home.homeDirectory = "/home/reihori";
  home.sessionVariables.LOCALE_ARCHIVE = "${pkgs.glibcLocales}/lib/locale/locale-archive";
}
