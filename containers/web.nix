{ lib, ... }: let
        rootDomain = "sakg.dev";
    in 
    {
        containers.web = {
            autoStart = true;

            privateNetwork = true;
            hostAddress = "192.168.100.10";
            localAddress = "192.168.100.11";

            config = { config, pkgs, ... } : {
                security.pki.certificates = [
                    "${config.security.acme.certs.${rootDomain}.directory}/fullchain.pem"
                    "${config.security.acme.certs.${rootDomain}.directory}/chain.pem"
                    "${config.security.acme.certs.${rootDomain}.directory}/key.pem"
                ];
                security.acme = {
                    defaults.webroot = "/var/lib/acme/acme-challenge/";
                    acceptTerms = true;
                    defaults.email = "me@${rootDomain}";
                    certs = {
                        ${rootDomain} = {
                            group = config.services.nginx.group;
                            email = "me@${rootDomain}";
                            webroot = "/var/lib/acme/challenges-sakg";
                            extraDomainNames = [
                                "www.${rootDomain}"
                            ];
                        };
                    };
                };

                users.users.nginx.extraGroups = [ "acme" ];
                services.nginx = {
                    enable = true;
                    virtualHosts = {
                        ${rootDomain} = {
                            serverName = rootDomain;
                            useACMEHost = rootDomain;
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
