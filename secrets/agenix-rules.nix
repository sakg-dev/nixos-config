let
    server = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIF87/ZIzPZi5Mt4xGhv3hPlJyxL5AxxLUYSoj9KppO9C root@nixos";
    servers = [ server ];
in
{
    "sakg-hashed-pass.age".publicKeys = servers;
    "sakg-email.age".publicKeys = servers;
}
