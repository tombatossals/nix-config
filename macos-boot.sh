#!/usr/bin/env sh

#sudo launchctl bootstrap system /Library/LaunchDaemons/org.nixos.nix-daemon.plist
sudo launchctl kickstart -k system/systems.determinate.nix-daemon
