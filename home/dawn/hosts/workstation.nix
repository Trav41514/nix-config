{ inputs, config, pkgs, ... }:
{
  home.packages = with pkgs; [
    handbrake
    audacity
    polychromatic
  ];

  programs.obs-studio = {
    enable = true;
    plugins = with pkgs.obs-studio-plugins; [
      obs-pipewire-audio-capture
      obs-composite-blur
      #obs-stroke-glow-shadow
    ];
  };
}