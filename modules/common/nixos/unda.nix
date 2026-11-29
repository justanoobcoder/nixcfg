{ inputs, ... }: {
  flake.nixosModules.unda = { config, ... }: {
    imports = [ inputs.unda.nixosModules.default ];

    programs.unda = {
      enable = true;
      systemd.enable = true;
      # The user isn't in the input group; the keystroke overlay asks through polkit instead.
      keystrokes.enable = true;
      greeter = {
        enable = true;
        syncUser = config.nixcfg.primaryUser;
      };
    };
  };
}
