{ inputs, ... }:

# Servidor personal de Rex para el usuario `nixos`, como servicio systemd de
# usuario. Los clientes se conectan por SSH (`rex -S ssh://nixos@mimir`), así
# que no hace falta abrir ningún puerto.
#
# Tras actualizar Rex, el servidor en marcha sigue con la versión anterior para
# no cerrar las sesiones; se aplica con `systemctl --user restart rex`.
{
  # Arranca los servicios del usuario con la máquina y los mantiene al cerrar
  # sesión; sin esto el servidor moriría con cada logout.
  users.users.nixos.linger = true;

  home-manager.users.nixos = {
    imports = [ inputs.rex.homeManagerModules.default ];

    services.rex.enable = true;

    # El guard se instala en ~/.ssh/config vía programs.ssh, que mimir no usa.
    programs.rex.sshGuard = false;
  };
}
