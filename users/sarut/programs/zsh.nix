{ ... }:

{
  programs.zsh = {
    enable = true;
    
    # Oh My Zsh configuration
    oh-my-zsh = {
      enable = true;
      plugins = [ "git" "docker" ];
      theme = "robbyrussell";
    };
    
    # Shell aliases
    shellAliases = {
      # Navigation
      ll = "ls -lah";
      c = "clear";
      yeet = "sudo rm -rf";
      
      # NixOS system rebuild
      rebuild = "sudo nixos-rebuild switch --flake ~/.dotfiles#nixos-sarut";
      
      # Home Manager rebuild
      hm = "home-manager switch --flake ~/.dotfiles/users/sarut#sarut";

      # UV venv activate
      uv-act = "source .venv/bin/activate";
      # Nix flake templates
      flake-list = "nix flake show ~/.dotfiles";
    };
    
    # Additional zsh configuration
    initContent = ''
      export KUBECONFIG=/home/sarut/Confident/fuse-staging-kubeconfig.yaml
      # Add any custom zsh config here
      flake-init() {
        if [ -z "$1" ]; then
          echo "Usage: flake-init <template-name>"
          echo "Available templates:"
          nix flake show ~/.dotfiles | grep "template:"
        else
          nix flake init -t ~/.dotfiles#$1
        fi
      }
    '';
  };
}
