{
  inputs,
  ...
}:
{
  flake.nixosModules.nixosPcPackages =
    { pkgs, ... }:
    let
      inherit (pkgs.stdenv.hostPlatform) system;
      ladybirdPkgs = inputs.nixpkgs-ladybird.legacyPackages.${system};
      # Bump past the PR's 2026.49.2 ahead of the PR itself. Built locally: the PR author's
      # cache has no build of this version. Drop the override once the PR catches up.
      ladybird = ladybirdPkgs.ladybird.overrideAttrs (
        finalAttrs: prev: {
          version = "2026.50.0";
          src = prev.src.override {
            tag = finalAttrs.version;
            hash = "sha256-hgpE1qyHSB71Ll+KPley+KXpPQg99edDbmhRIpfgCkU=";
          };
          cargoDeps = ladybirdPkgs.rustPlatform.fetchCargoVendor {
            inherit (finalAttrs) pname version src;
            hash = "sha256-htUEGrjHnloygPL6neIQCmkKI9zUEps+2BmR8Ti5qJU=";
          };
        }
      );
    in
    {
      # Ladybird from https://github.com/NixOS/nixpkgs/pull/584562, prebuilt by the PR
      # author's nixpkgs-review-gha run. The nixpkgs-ladybird pin is that run's merge commit, so
      # the output hash matches their cache. Drop the pin, this cache and its key once the PR
      # reaches nixos-unstable.
      nix.settings = {
        substituters = [ "https://schembriaiden.cachix.org" ];
        trusted-public-keys = [
          "schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is="
        ];
      };

      environment.systemPackages = with pkgs; [
        # desktop
        adw-gtk3
        bibata-cursors
        brightnessctl
        godot
        gpu-screen-recorder
        imv
        keepassxc
        kdePackages.breeze-icons
        kdePackages.qt6ct
        libsForQt5.qt5ct
        lutris
        mpv
        playerctl
        tela-circle-icon-theme
        vesktop
        wl-clipboard

        # cli
        cachix
        claude-code
        eza
        fastfetch
        fd
        fzf
        gh
        git
        jq
        killall
        lazygit
        python3
        ripgrep
        starship
        yazi
        zoxide

        # others
        inputs.self.packages.${system}.disk-hogs
        inputs.jnix.packages.${system}.rustidian
        inputs.jnix.packages.${system}.mailcraft
        inputs.jnix.packages.${system}.zalux
        inputs.antigravity-nix.packages.${system}.google-antigravity-ide
        inputs.ditto.packages.${system}.default
        inputs.fcitx5-jot.packages.${system}.jot-settings
        inputs.jotty.packages.${system}.default
        inputs.helium.packages.${system}.default
        inputs.keywave.packages.${system}.default
        ladybird
        inputs.luciole.packages.${system}.default
        inputs.noobvim.packages.${system}.default
      ];
    };
}
