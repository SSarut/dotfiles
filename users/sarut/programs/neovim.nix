{
  pkgs,
  inputs,
  ...
}: {
  # Use nixCats as a package, not a module
  home.packages = [
    inputs.nixCats.packages.${pkgs.system}.default
  ];

  # Set as default editor
  home.sessionVariables = {
    EDITOR = "nvim";
  };
}
