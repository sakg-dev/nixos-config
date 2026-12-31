let
    server = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOyyaNEUXY5xhal7ydY8DQRuh3ZdAh3Cj45tvgZmB9Dw root@nixos";
    servers = [ server ];
in
{
    "sakg-hashed-pass.age".publicKeys = servers;
    "sakg-email.age".publicKeys = servers;
}
