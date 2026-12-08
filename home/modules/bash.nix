{ config, ... }:

{
  programs.starship.enableBashIntegration = false;
  programs.bash = {
    enable = true;
    profileExtra = ''
      if [[ -r /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh ]]; then
        source /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
      fi
      if [[ $- == *i* && -t 0 && ! -v BASH_EXECUTION_STRING ]] && shopt -q login_shell; then
        exec ${config.programs.fish.package}/bin/fish --login
      fi
    '';
  };
}
