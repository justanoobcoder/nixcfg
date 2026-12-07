{
  # Smart card daemon: lets ykman reach the YubiKey's CCID applets (OATH, PIV, OpenPGP).
  flake.nixosModules.pcscd = _: {
    services.pcscd.enable = true;
  };
}
