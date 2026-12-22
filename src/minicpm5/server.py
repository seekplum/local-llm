import sys

from mlx_vlm.server import main as _server_main

DEFAULT_MODEL = "openbmb/MiniCPM5-15B-A2.5B-MLX"


def main() -> None:
    if "--model" not in sys.argv:
        sys.argv[1:1] = ["--model", DEFAULT_MODEL]
    _server_main()
