#!/bin/bash
# List available PyTorch GPU devices

if ! command -v uv &> /dev/null
then
    echo "uv is not installed."
    exit 1
fi

set -x
uv run python -c \
"import torch; print('Available GPU devices:', torch.cuda.device_count()); [print(f'Device {i}:', torch.cuda.get_device_name(i)) for i in range(torch.cuda.device_count())]"