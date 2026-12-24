{ pkgs, ... }:
{

  home.packages = with pkgs; [
    (btop.override {
      rocmSupport = stdenv.hostPlatform.isLinux;
    })
  ];
}
