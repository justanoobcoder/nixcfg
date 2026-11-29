{ self, ... }:
{
  # Everything a host needs to have hiepnh: the account and its home-manager config.
  flake.nixosModules.userHiepnh =
    { pkgs, ... }:
    {
      users.users.hiepnh = {
        isNormalUser = true;
        shell = pkgs.fish;
        # Not input: it lets every program read every key; keywave's service gets it alone. Not
        # audio: PipeWire does not need it, and it lets programs open sound cards directly.
        extraGroups = [
          "wheel"
          "power"
          "video"
          "networkmanager"
          "uinput"
        ];
      };

      nix.settings.trusted-users = [ "hiepnh" ];

      home-manager.users.hiepnh = self.homeModules.userHiepnh;
    };
}
