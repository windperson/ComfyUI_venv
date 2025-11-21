#!/bin/bash
# When running on WSL, Using Linux source (. operator) command after done uv sync
origin_dir=$(pwd)
location=$(uv pip show torch | grep Location | awk -F ": " '{print $2}')
cd ${location}/torch/lib/
if [ -f "libhsa-runtime64.so" ];
then
    rm libhsa-runtime64.so
    echo "Removed libhsa-runtime64.so"
fi 
unset location
cd ${origin_dir}
unset origin_dir
