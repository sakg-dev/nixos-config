let
    server = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJWYqb/Gm+bmeCDlnc/BkVUYyYdeieE1R0xRKWndQI5l root@nixos";
    servers = [ server ];
in
{
    "sakg-hashed-pass.age".publicKeys = servers;
    "sakg-email.age".publicKeys = servers;
}
