{pkgs, ...}: {
  home.packages = [
    # ─────────────────────────────────────────────
    # Python
    # ─────────────────────────────────────────────
    pkgs.python3Packages.pip
    pkgs.python3Packages.virtualenv
    pkgs.python3Packages.setuptools
    pkgs.python3Packages.black
    pkgs.python3Packages.flake8
    pkgs.python3Packages.mypy
    pkgs.python3Packages.requests
    pkgs.python3Packages.scipy
    pkgs.python3Packages.numpy
    pkgs.python3Packages.pandas
    pkgs.python3Packages.matplotlib
    pkgs.python3Packages.torch
    pkgs.python3Packages.scikit-learn
    pkgs.python3Packages.jupyterlab
    pkgs.python3Packages.django
    pkgs.python3Packages.flask
    pkgs.python3Packages.fastapi
    pkgs.python3Packages.sqlalchemy
    pkgs.python3Packages.pydantic
    pkgs.python3Packages.uvicorn
    pkgs.uv
  ];

  # pip
  home.file.".config/pip/pip.conf".text = ''
    [global]
    user = true
  '';

  home.sessionVariables = {
    PIP_USER = "1";
  };

  # Weather.py wrapper
  home.file.".local/bin/weather" = {
    text = ''
      #!/bin/sh
      exec ${
        pkgs.python3.withPackages (p: [p.requests])
      }/bin/python3 "$HOME/.config/waybar/scripts/Weather.py" "$@"
    '';
    executable = true;
  };

  home.sessionPath = [
    "${pkgs.python3}/bin"
    "$HOME/.cargo/bin"
  ];
}
