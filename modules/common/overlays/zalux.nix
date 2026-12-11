{ inputs, ... }:
{
  # GPUI's Wayland backend neither reports the text around the cursor nor deletes it when asked to,
  # so fcitx5-jot cannot edit committed text in Zalux in its Surrounding mode.
  flake.overlays.zalux = _: prev: {
    zalux = inputs.jnix.packages.${prev.stdenv.hostPlatform.system}.zalux.overrideAttrs (old: {
      postPatch = (old.postPatch or "") + ''
        patch -p1 -d "$cargoDepsCopy"/source-registry-0/gpui-pre-linux-* \
          < ${./zalux-surrounding-text.patch}
      '';
    });
  };
}
