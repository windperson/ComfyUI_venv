This repository is for you easily setup ROCm accelerated [PyTorch](https://pytorch.org) environment for running ComfyUI in WSL.

To use this, Have a WSL Ubuntu distribution that on a AMD GPU machine which capable to install & run ROCm.

Install software packages steps:

## PyTorch

1. [Install ROCm](https://rocm.docs.amd.com/projects/radeon-ryzen/en/latest/docs/install/installrad/wsl/install-radeon.html) on it.
2. [Install uv](https://docs.astral.sh/uv/getting-started/installation/).
3. On an Internet connection avaialbe situation, Run `uv sync`, wait for uv install all packages finishing. 
4. Run `wsl_after_uv_sync.sh` to remove AMD PyTorch WSL non-compatible runtime lib.

After done above steps, you can activate Python venv that has Pytorch installed:

```sh
source ./.venv/bin/activate
```

And the `list_pytorch_gpu_device.sh` & `show_pytorch_info.sh` are two handy scripts to verify GPU acceleration & various software/hardware version info of PyTorch.

---

***Notes***:

1. If you experience error log like below when running ComfyUI:
   
    ```
    python: ./sources/wsl/libhsakmt/src/wddm/queue.cpp:1052: wsl::thunk::SDMAQueue::SDMAQueue(wsl::thunk::WDDMDevice*, void*, uint64_t, uint32_t, bool): Assertion `ret' failed.
    ```

    You can disable SDMA by setting [environment variable `HSA_ENABLE_SDMA=0`](https://rocm.docs.amd.com/projects/ROCR-Runtime/en/latest/api-reference/environment_variables.html) before running ComfyUI or set in your shell profile:

    ```sh
    export HSA_ENABLE_SDMA=0
    ```