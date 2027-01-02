let
    server = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJjFZuiDks4BJVqOm7dJ7tvKq+NNvXGvqJJzjTqR4bJC root@nixos";
    servers = [ server ];
in
{
    "sakg-hashed-pass.age".publicKeys = servers;
    "sakg-email.age".publicKeys = servers;
}
