{ lib, pkgs, config, ... }:{
    containers.web = {
        autoStart = true;

        privateNetwork = true;
        hostAddress = "192.168.100.10";
        localAddress = "192.168.100.11";

        config = { config, pkgs, ... } : {
            security.pki.certificates = [
                "${config.security.acme.certs."sakg.dev".directory}/fullchain.pem"
                "${config.security.acme.certs."sakg.dev".directory}/chain.pem"
                "${config.security.acme.certs."sakg.dev".directory}/key.pem"
            ];
            security.acme = {
                defaults.webroot = "/var/lib/acme/acme-challenge/";
                acceptTerms = true;
                defaults.email = "me@sakg.dev";
                certs = {
                    "sakg.dev" = {
                        group = config.services.nginx.group;
                        email = "me@sakg.dev";
                        webroot = "/var/lib/acme/challenges-sakg";
                        extraDomainNames = [
                            "www.sakg.dev"
                        ];
                    };
                };
            };

            users.users.nginx.extraGroups = [ "acme" ];
            services.nginx = {
                enable = true;
                virtualHosts = {
                    "sakg.dev" = {
                        serverName = "sakg.dev";
                        useACMEHost = "sakg.dev";
                        root = "/var/www/psite";
                        forceSSL = true;
                        acmeRoot = "/var/lib/acme/challenges-sakg";
                    };
                };
            };

            networking.firewall.allowedTCPPorts = [ 80 443 ];
            networking.useHostResolvConf = lib.mkForce false;

        };
    };
}
