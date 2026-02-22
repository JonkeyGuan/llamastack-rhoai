#!/usr/bin/env bash

podman build --arch amd64 --os linux -t quay.io/jonkey/llama-stack:rhoai-v3.2-1 -f Containerfile .
podman push quay.io/jonkey/llama-stack:rhoai-v3.2-1
