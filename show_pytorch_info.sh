#!/bin/bash
# Invoke torch.utils.collect_env to gather PyTorch environment information

if ! command -v uv &> /dev/null
then
    echo "uv is not installed."
    exit 1
fi

set -x
uv run python -m torch.utils.collect_env