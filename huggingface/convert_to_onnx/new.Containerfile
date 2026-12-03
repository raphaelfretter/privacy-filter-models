## STAGE 1. Download Hugging Face Transformers model (safetensors)
FROM registry.access.redhat.com/ubi10/python-314-minimal:latest AS download

USER root

RUN pip install --no-cache-dir optimum[onnx] onnx-runtime transformers \
    && optimum-cli export onnx --model openai/privacy-filter /models

## STAGE 2. Modelcar with ORT GenAI package only
FROM registry.access.redhat.com/ubi10/ubi-micro:latest

LABEL org.opencontainers.image.source="https://github.com/raphaelfretter/privacy-filter-models"

COPY --from=download /models/ /models/

RUN chmod -Rf 775 /models

USER 1001
