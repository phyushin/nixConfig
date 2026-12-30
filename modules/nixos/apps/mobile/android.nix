# Mobile app testing: Android SDK/tooling and iOS device support.
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    android-studio
    android-tools # doesn't work on aarch64
    apktool
    apksigner
    jadx
    libimobiledevice
    scrcpy
  ];
}
