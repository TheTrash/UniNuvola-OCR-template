FROM quay.io/uninuvola/base:main

# DO NOT EDIT USER VALUE
USER root

## -- ADD YOUR CODE HERE !! -- ##

# System utilities
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        curl ca-certificates git unzip pciutils && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# Nvidia Container Toolkit environment variables to expose the GPU
ENV NVIDIA_VISIBLE_DEVICES=all
ENV NVIDIA_DRIVER_CAPABILITIES=compute,utility
ENV LD_LIBRARY_PATH=/usr/local/nvidia/lib64:/usr/local/cuda/lib64:$LD_LIBRARY_PATH

# Avoid PEP 668 issues on newer Ubuntu/Debian images if system Python is used
ENV PIP_BREAK_SYSTEM_PACKAGES=1

# Ensure pip is available for the active python3, then install PyTorch 2.6 (CUDA 12.4) + Transformers v5
RUN (python3 -m pip --version || (apt-get update && apt-get install -y --no-install-recommends python3-pip && rm -rf /var/lib/apt/lists/*)) && \
    python3 -m pip install --no-cache-dir --upgrade pip && \
    python3 -m pip install --no-cache-dir \
        torch==2.6.0 \
        torchvision==0.21.0 \
        --index-url https://download.pytorch.org/whl/cu124 && \
    python3 -m pip install --no-cache-dir \
        "transformers>=5.23.0" \
        accelerate \
        pillow \
        safetensors \
        einops

## --------------------------- ##

# DO NOT EDIT USER VALUE
USER jovyan
