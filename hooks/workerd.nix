{
  outputs = { ... }: {
    lib.workerdHook = pkgs: pkgs.lib.optionalString pkgs.stdenv.isLinux ''
      w=$(find "$PWD/node_modules" -type f -path '*/@cloudflare/workerd-linux-*/bin/workerd' 2>/dev/null | head -n1)

      if [ -n "$w" ]; then
        mkdir -p "$PWD/node_modules/.cache"
        export MINIFLARE_WORKERD_PATH="$PWD/node_modules/.cache/workerd-patched"
        cp --remove-destination "$w" "$MINIFLARE_WORKERD_PATH"
        chmod u+wx "$MINIFLARE_WORKERD_PATH"
        ${pkgs.patchelf}/bin/patchelf --set-interpreter ${pkgs.stdenv.cc.bintools.dynamicLinker} "$MINIFLARE_WORKERD_PATH"
      fi
    '';
  };
}
