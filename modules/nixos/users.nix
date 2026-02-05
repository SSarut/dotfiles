{pkgs, ...}: {
  # Enable zsh system-wide
  programs.zsh.enable = true;

  # Available shells
  environment.shells = with pkgs; [zsh bash];

  # Default shell for new users
  users.defaultUserShell = pkgs.zsh;

  # User definitions
  users.users.sarut = {
    isNormalUser = true;
    description = "Sarut";
    extraGroups = [
      "wheel" # sudo access
      "docker" # docker access
      "networkmanager" # network management
      "input"
    ];
    shell = pkgs.zsh;
  };

  security.polkit.extraConfig = ''
    polkit.addRule(function(action, subject) {
      if ((action.id == "org.freedesktop.login1.power-off" ||
           action.id == "org.freedesktop.login1.reboot") &&
          subject.user == "sarut") {
        return polkit.Result.YES;
      }
    });
    
    polkit.addRule(function(action, subject) {
      if ((action.id == "org.freedesktop.policykit.exec" &&
           action.lookup("program") == "${pkgs.input-remapper}/bin/input-remapper-control") &&
          subject.isInGroup("input")) {
        return polkit.Result.YES;
      }
    });
  '';
}
