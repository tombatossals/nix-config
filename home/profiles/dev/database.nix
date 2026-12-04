{ pkgs, ... }:

{
  home.packages = with pkgs; [
    sqlite
    postgresql

    # REPLs con autocompletado y resaltado, uno por motor.
    litecli # sqlite
    # mysql/mariadb. En nixos-26.11 mycli 2.20.0 exige pycryptodomex~=3.23.0
    # pero nixpkgs trae la 3.24.1 y el check de dependencias rompe el build;
    # se relaja hasta que se corrija upstream.
    (mycli.overridePythonAttrs (old: {
      pythonRelaxDeps = (old.pythonRelaxDeps or [ ]) ++ [ "pycryptodomex" ];
    }))
    pgcli # postgresql

    usql # cliente universal; una sola sintaxis de conexión para todos
  ];
}
