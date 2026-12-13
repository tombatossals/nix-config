{ ... }:

{
  # Actualización automática del sistema (sin reboot automático).
  # Sigue el flake publicado en GitHub (el host se elige por hostname): solo
  # aplica lo que ya está comiteado, el flake.lock se actualiza a mano.
  system.autoUpgrade = {
    enable = true;
    flake = "github:tombatossals/nix-config";
    allowReboot = false;
    dates = "04:00";
  };
}
