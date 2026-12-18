{ pkgs, ... }:
let
  ghostty-cursor-shaders = pkgs.fetchFromGitHub {
    owner = "sahaj-b";
    repo = "ghostty-cursor-shaders";
    rev = "0a274beac8b93ee6ce6b94402b7313a0417b8e38";
    hash = "sha256-B7B6K7Ee4uJlW8zzLP3ILgddnbcIQyNimY+rVllzbR0=";
  };

  ghostty-shader-playground = pkgs.fetchFromGitHub {
    owner = "KroneCorylus";
    repo = "ghostty-shader-playground";
    rev = "7295ebf717f236f114912ec5de0d8ce91661448f";
    hash = "sha256-Z3jF76MnyEGQuzfeZNTyOhpGAiGfhm6rnkdeBIpsJck=";
  };
in {
  home.file = {
    ".config/ghostty/config".source             = ../../home/.config/ghostty/config;
    ".config/ghostty/shaders".source            = ghostty-cursor-shaders;
    ".config/ghostty/shaders-playground".source = "${ghostty-shader-playground}/public/shaders";
  };
}
