#!/bin/bash

set -euo pipefail

cd "$(dirname "$0")/.."

MODEL="${MODEL-openbmb/MiniCPM5-15B-A2.5B-MLX}"

command -v uv >/dev/null || {
    echo "未找到 uv，请先安装: https://docs.astral.sh/uv/" >&2
    exit 1
}

# 仅在缺少虚拟环境或依赖定义变更时同步
if [ ! -d .venv ]; then
    uv sync
fi

# 确认 mlx-vlm 入口已安装
[ -x .venv/bin/mlx_vlm.server ] || {
    echo "mlx_vlm.server 未安装，请检查 uv sync 输出" >&2
    exit 1
}

# 模型已在 HF 缓存中则跳过下载
HF_HOME="${HF_HOME:-$HOME/.cache/huggingface}"
cache_dir="$HF_HOME/hub/models--${MODEL//\//--}"
if [ -n "$(ls -A "$cache_dir/snapshots" 2>/dev/null)" ]; then
    echo "模型已缓存，跳过下载: $MODEL"
else
    uv run hf download "$MODEL"
fi

# 默认模型放在最前，用户传入的 --model 会覆盖它（argparse 取最后一个值）
exec uv run mlx_vlm.server --model "$MODEL" "$@"
