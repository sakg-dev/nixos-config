{ lib, ... }: let
    rootDomain = "sakg.dev";
in 
{
    containers.web = {
        # ephemeral = true;
        autoStart = true;
        timeoutStartSec = "5min";

        privateNetwork = true;
        hostAddress = "192.168.100.10";
        localAddress = "192.168.100.11";

        config = { config, pkgs, ... } : {
            security.acme = {
                acceptTerms = true;
                defaults.email = "me@${rootDomain}";
            };

            services.nginx = {
                enable = true;
                virtualHosts = {
                    "${rootDomain}" = {
                        forceSSL = true;
                        enableACME = true;
                        serverName = rootDomain;
                        root = "/var/www/psite";
                    };
                };
            };

            networking = {
                firewall.allowedTCPPorts = [ 80 443 ];
                useHostResolvConf = lib.mkForce false;
            };
            services.resolved.enable = true;

            system.stateVersion = "26.05";
        };
    };
}
