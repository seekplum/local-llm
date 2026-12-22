# 本地模型

```bash
uv sync
./bin/run_minicpm5.sh
```

默认下载并启动 `openbmb/MiniCPM5-15B-A2.5B-MLX`，可通过环境变量 `MODEL` 切换：

```bash
MODEL=openbmb/Other-Model ./bin/run_minicpm5.sh
```

也可直接调用 mlx-vlm 命令：

```bash
uv run mlx_vlm.server --model "$MODEL"
uv run mlx_vlm.generate --model "$MODEL" --prompt "你好"
```
