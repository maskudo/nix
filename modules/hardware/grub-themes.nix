{ inputs, ... }:
{
  imports = [ inputs.grub2-themes.nixosModules.default ];
}
