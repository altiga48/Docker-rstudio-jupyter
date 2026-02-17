# CUDA 12.4 GPU Container

## RStudio Server + JupyterLab + SSH + X11 + ImageJ + 3D Slicer

------------------------------------------------------------------------

## Overview

This project provides a production-ready Docker image based on:

-   NVIDIA CUDA 12.4 (Ubuntu 22.04)
-   RStudio Server (PAM authentication)
-   JupyterLab (auto-login, no token)
-   Miniconda environment (py311-gpu-img)
-   SSH (root login enabled)
-   X11 forwarding support
-   Fiji (ImageJ)
-   3D Slicer

The container works out-of-the-box for GPU research workloads, data
science, medical imaging, and scientific computing.

------------------------------------------------------------------------

# Features

## GPU Support

-   Built on nvidia/cuda:12.4.1-runtime-ubuntu22.04
-   Compatible with NVIDIA Container Toolkit
-   Works with –gpus all

## RStudio Server

-   Port 8787
-   PAM-based authentication
-   Runs sessions as non-root rstudio user

## JupyterLab

-   Port 8888
-   No token/password required
-   Uses Conda environment py311-gpu-img

## SSH Access

-   Port 22 (map to 2020 recommended)
-   Root login enabled
-   X11 forwarding enabled

## X11 GUI Applications

Supports: - imagej (Fiji) - slicer (3D Slicer)

------------------------------------------------------------------------

# Ports

| Service | Container | Recommended Host |
|---------|-----------|------------------|
| SSH     | 22        | 2020             |
| RStudio | 8787      | 8787             |
| Jupyter | 8888      | 8888             |

------------------------------------------------------------------------

# Build

docker build -f Dockerfile.tini.supervisord -t cud-rst-jup:oob .

------------------------------------------------------------------------

# Run

docker run -d  
–name cud-rst-jup  
–gpus all  
-p 2020:22  
-p 8787:8787  
-p 8888:8888  
cud-rst-jup:oob

------------------------------------------------------------------------

# SSH

ssh -X root@<HOST_IP> -p 2020

Default credentials: Username: root Password: root

------------------------------------------------------------------------

# RStudio

http://<HOST_IP>:8787

------------------------------------------------------------------------

# Jupyter

http://<HOST_IP>:8888

------------------------------------------------------------------------

# Conda Environment

Environment name: py311-gpu-img Auto-activated in SSH and Jupyter.

------------------------------------------------------------------------

# X11 Usage

On Windows install VcXsrv or Xming. Start it before SSH session.
(optionally: use putty/MobaXterm to connect with ssh)

Test:

echo $DISPLAY xclock imagej slicer

------------------------------------------------------------------------

# Important !!
make sure 'no-cgroups = false' is set on the host side to allow NVIDIA Container Toolkit GPU access.

on the host:  /etc/nvidia-container-runtime/config.toml

------------------------------------------------------------------------

# Security Notice

This image is intended for internal or research use.

Jupyter has no authentication. Root SSH login enabled. RStudio uses PAM
authentication.

For production: - Disable root SSH - Enable Jupyter token - Restrict
network access - Use reverse proxy with SSL

------------------------------------------------------------------------

End of README
