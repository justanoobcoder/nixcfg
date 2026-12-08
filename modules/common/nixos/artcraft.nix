{ inputs, ... }:
{
  flake.nixosModules.artcraft =
    { pkgs, ... }:
    {
      environment.systemPackages = with inputs.jnix.packages.${pkgs.stdenv.hostPlatform.system}; [
        photocraft
        vectorcraft
        pdfcraft
        wordcraft
        gridcraft
        deckcraft
      ];

      # The apps' text tools look for fonts only under /usr/share/fonts, not through fontconfig.
      fonts.fontDir.enable = true;
      systemd.tmpfiles.rules = [
        "d /usr/share 0755 root root -"
        "L+ /usr/share/fonts - - - - /run/current-system/sw/share/X11/fonts"
      ];
    };
}
