## NixOS Config

This is my attempt at creating a replicatable build for testing that has _hopefully_ everything you need to go from live CD to up and running in less than an hour - current testing is _around_ 25 mins :)


## Getting Started From Fresh Install
Open the base configuration
```bash
sudo nano /etc/nixos/configuration.nix
```

Add the following packages into the `environment.systemPackages = with pkgs; []` config section

- git
- vscode

Once these are added run `sudo nixos-rebuild switch` to install git and vscode!
Next - clone the repo and CD into the nixConig directory

Then follow the steps below to apply the config


## Applying The Config


cd into the root of the repo directory and run the `copy-hw-config.sh` script or following command:

```bash
sudo cat /etc/nixos/hardware-configuration.nix > ./hosts/default/hardware-configuration.nix
```

This will overwrite the existing hardware configuration (nix needs the file to be tracked by git so ... this is what you do)

Make the relevant changes in the `modules/nixos/tester.nix` for your user on lines 15 and 25 

Edit the lines 23,45 and 101 in your `configuration.nix` ( in the current folder ) to reflect your hostname 

Edit the `flake.nix` and change `voidsent = nixpkgs.lib.nixosSystem` to the name of the config (in this case we're using  hostname) `<hostname> = nixpkgs.lib.nixosSystem` (line 58)

Once that's done, run the following to apply the configuration to the device where `<hostname>` is the name that you added to the flake.nix

## Nessus 

if the docker file doesnt pull use the following command
'sudo docker pull tenable/nessus:latest-ubuntu'


```bash
sudo nixos-rebuild switch --flake .#$hostname 
```

This will take the configuration from the current folder and apply it to the machine (if it's the first time running it, it will take a little time)

## Secure Boot Stuff

disable secure boot first

install nix #base

install sbctl by adding to your configuration.nix


sudo sbctl create-keys # create new keys 
sudo sbctl enroll-keys --microsoft # sign them with microsoft 

sudo sbctl verify # check things are signed

sudo bootctl install # install to the boot stuff

install the flake 
sudo nixos-rebuild boot --flake .#gridania 
sudo nixos-rebuild switch --flake .#hostname

---

## Working notes (brain)

This folder is the working copy of `https://github.com/phyushin/nixConfig`,
cloned as the basis for the new NixOS config (see `../README.md`).

### Dendritic layout

Every `.nix` file is a module; each directory's `default.nix` auto-imports its
siblings and subdirectories (via `modules/_lib.nix` → `importDir`). Drop a file
or a new app folder anywhere in the tree and it joins the config on the next
eval — no import lists to maintain.

```
flake.nix                      # thin: inputs + gridania nixosSystem
hosts/
  <host>/
    default.nix                # host entry point (hardware + configuration + lanza)
    configuration.nix          # host-specific settings (plain module)
    hardware-configuration.nix # generated (scripts/copy-hw-config.sh)
    home.nix                   # Home Manager module (not yet wired into flake)
modules/
  _lib.nix                     # importDir helper (non-module)
  default.nix                  # auto-imports nixos/*
  nixos/
    core/                      # user account (tester.nix), base-level modules
    services/                  # docker (+ nessus), postgresql,
                               # matrix-synapse, keycloak (OIDC IdP)
    apps/                      # applications by domain:
      web-app/                 #   browsers, API/proxy testing (burp, bruno, ...)
      mobile/                  #   android studio, apktool, jadx, scrcpy, ...
      network/                 #   nmap, DNS enum, VPN/bluetooth, tailscale
      cloud/                   #   terraform, k8s, awscli, containers
      pentest/                 #   metasploit, nikto, ffuf, nuclei, ...
      dev/                     #   editors, language toolchains, databases
      desktop/                 #   comms, office/graphics apps
      games/                   #   steam, emulators, wine
      utilities/               #   misc CLI/system tools
```

- Unstable packages: modules destructure `pkgs-unstable` from the flake's
  `specialArgs` — no currying anywhere.
- Flake inputs: nixpkgs 25.11 (stable) + nixpkgs-unstable, lanzaboote v1.0.0,
  hyprland, headplane. System: x86_64-linux, unfree allowed.
- Active configurations: `gridania` (pentesting laptop, UEFI + lanzaboote)
  and `voidsent` (test-bed VM at 10.0.0.222, BIOS boot → grub, no
  lanzaboote). `hosts/default` is the template for a fresh machine.
- `scripts/copy-hw-config.sh [hostname]` copies the running system's
  hardware scan into `hosts/<hostname>/` (defaults to `hostname`).
- SSH to test bed: `ssh -i ..\..\ai_bot_key phyu@10.0.0.222` (key in
  `brain/`); repo lives at `~/nixos-config` there. Note: nix's git flake
  source only sees committed files — commit before evaluating on the VM.
- Status (2026-12-30): dendritic conversion, matrix/keycloak/postgres
  services, and the voidsent host are committed; pushed to GitHub through
  `9a945ed`. First `nixos-rebuild switch --flake .#voidsent` on the VM was
  in progress (25.11 module fixes along the way: synapse `extras`, keycloak
  `passwordFile` must be a string path). Matrix + Keycloak use placeholders
  (`sso.example.com` / `matrix.example.com`, `changeme` passwords) — fix
  before real use. `home.nix` still orphaned (home-manager not a flake input).