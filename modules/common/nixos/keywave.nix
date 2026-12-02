{ inputs, ... }:
{
  # keywave as a system service: only its process gets the input group, so the user's other
  # programs cannot read keys from /dev/input. Its config and sounds come from the Nix store, where
  # those programs cannot change them.
  flake.nixosModules.keywave =
    { config, pkgs, ... }:
    {
      imports = [ inputs.keywave.nixosModules.default ];

      services.keywave = {
        enable = true;
        user = config.nixcfg.primaryUser;
        # Keys come through keyd's virtual keyboard (swap-capslk-esc.nix). keyd's `[ids] *` only
        # grabs keyboards, so clicks come straight from the mouse, never through its virtual pointer.
        configFile = pkgs.writeText "keywave.conf" ''
          volume = 1.0
          keyboard_volume = 1.0
          mouse_volume = 0.2
          keyboard_device = keyd virtual keyboard
          mouse_device = Compx 2.4G Receiver Mouse
        '';
      };
    };
}
