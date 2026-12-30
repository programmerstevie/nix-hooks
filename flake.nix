{
  outputs = { ... }: {
    lib.workerd = import ./hooks/workerd.nix;
  };
}
