FROM quay.io/opendatahub/llama-stack:rhoai-v3.2-latest

ENV TARGET_PATH=/opt/app-root/lib/python3.12/site-packages/llama_stack/providers/remote/tool_runtime/model_context_protocol/model_context_protocol.py

USER root

COPY model_context_protocol.py ${TARGET_PATH}

RUN chown 1001:0 ${TARGET_PATH} && \
    chmod 664 ${TARGET_PATH} && \
    rm -rf $(dirname ${TARGET_PATH})/__pycache__

USER 1001
