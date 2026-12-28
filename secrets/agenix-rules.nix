let
    server = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJUMu8DsbOT2QUiuKx0z/QwlvJr9xgEdZNe5ST6MLfw/ root@nixos";
    servers = [ server ];
in
{
    "sakg-hashed-pass.age".publicKeys = servers;
    "sakg-email.age".publicKeys = servers;
}
