My simple NixOS Config :)

## Commands
- Install NixOS: `sudo nix run github:nix-community/nixos-anywhere --extra-experimental-features nix-command --extra-experimental-features flakes -- --flake ./#vps --target-host IP`
- Rebuild NixOS: `nixos-rebuild switch --flake ./#vps --target-host "IP"`

## Steps after installation: 
- (T) Create user ssh key and add to github
- (T) Install Wakatime cli and configure it
- Reset Secrets with new system SSH
