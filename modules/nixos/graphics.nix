
{ pkgs, ... }:

{
  # AMD GPU driver
  services.xserver.videoDrivers = [ "amdgpu" ];
  
  # Graphics/OpenGL configuration
  hardware.graphics = {
    enable = true;
    enable32Bit = true;  # For 32-bit games/applications
    
    # AMD ROCm support
    extraPackages = with pkgs; [
      rocmPackages.clr.icd
    ];
  };
  
  # Utility packages for GPU testing/monitoring
  environment.systemPackages = with pkgs; [
    vulkan-tools  # vulkaninfo, vkcube
    mesa-demos    # glxinfo, glxgears
  ];
}
