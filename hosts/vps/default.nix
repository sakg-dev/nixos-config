{
    lib,
    pkgs,
    config,
    ...
}:{
    imports = [
        ./disk-config.nix
        ./hardware.nix
        ../../modules/programs.nix
        ../../modules/common/ssh.nix
        ../../containers/web.nix # containers.<name>.flake??
    ];

    boot.loader.grub = {
        efiSupport = true;
        efiInstallAsRemovable = true;
    };

    nix = {
        package = pkgs.nixVersions.latest;
        extraOptions = ''
          experimental-features = nix-command flakes
          keep-outputs = true
          keep-derivations = true
        '';

        settings = {
            substituters = ["https://sakg-dev.cachix.org"];
            trusted-public-keys = ["sakg-dev.cachix.org-1:xKRYgCYKAMIvX2a6ikjRX6EJ9UwviG3YbGU74I4mTzY="];
        };
    };

    environment.systemPackages = with pkgs; [ curl tree wget unzip ];

    age.identityPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];
    age.secrets.sakg-email.file=../../secrets/sakg-email.age;
    age.secrets.sakg-hashed-pass.file=../../secrets/sakg-hashed-pass.age;

    time.timeZone = "Asia/Kolkata";

    nix.gc.automatic = true;
    nix.gc.dates = "00:00";

    # TODO - give web container access to internet for git for below task and do that there
    systemd.services."site_update" = {
        path = [ pkgs.git ];
        script = ''
            cd /var/lib/nixos-containers/web/var
            mkdir -p www && cd www
            if [ -d "/var/lib/nixos-containers/web/var/www/psite" ]; then
                cd psite
                git pull -f
            else
                git clone https://github.com/sakg-dev/sakg.dev psite
            fi
        '';
        serviceConfig = {
            Type = "oneshot";
            User = "root";
        };
        startAt = "*:0/30";
    };

    networking.useNetworkd = true;
    systemd.network = {
        enable = true;
        networks."10-ens18" = {
            matchConfig.Name = "ens18";
            address = [
                "144.91.107.232/18"
            ];
            routes = [
                { Gateway = "144.91.64.1"; }
            ];
        };
    };
    networking = {
        firewall.allowedTCPPorts = [ 22 ];
        nat = {
            enable = true;
            externalIP = "144.91.107.232";
            internalInterfaces = [ "ve-+" ];
            externalInterface = "ens18";
            forwardPorts = [ # containers.<name>.forwardPorts ??
                { destination = "192.168.100.11:80"; sourcePort = 80; proto="tcp"; }
                { destination = "192.168.100.11:443"; sourcePort = 443; proto="tcp"; }
            ];
        };
    };

    users = {
        mutableUsers = false;
        users = {
            sakg = {
                isNormalUser = true;
                extraGroups = [ "wheel" ];
                openssh.authorizedKeys.keys = [ "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJ4NtN9GC7F/sH0R90hmhOEZbsZ2tMS73KjzHh9GRA8M me@sakg.dev" ];
                initialHashedPassword = "$y$j9T$GhNAMdM0FBPHhNCTnF/IO/$X2SCK11ouFESBgFo6q.5oMxGY0SIgU2CMTogZYgjDW8"; # abcd
                hashedPasswordFile = config.age.secrets.sakg-hashed-pass.path; # need to be commented while install
            };
        };
    };

    system.stateVersion = "24.05";
}
