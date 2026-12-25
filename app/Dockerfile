# Stage 1: dependencies + model
FROM python:3.13-slim AS builder
COPY requirements.txt .
RUN python -m venv /opt/venv && \
    /opt/venv/bin/pip install --no-cache-dir -r requirements.txt
RUN /opt/venv/bin/hf download \
      distilbert/distilbert-base-uncased-finetuned-sst-2-english \
      config.json model.safetensors tokenizer_config.json vocab.txt \
      --revision 714eb0fa89d2f80546fda750413ed43d93601a13 \
      --local-dir /model && \
    rm -rf /model/.cache && chmod 755 /model && chmod 644 /model/*

# Stage 2: runtime
FROM python:3.13-slim
ENV PATH="/opt/venv/bin:$PATH" PYTHONUNBUFFERED=1 \
    MODEL_DIR=/model HF_HUB_OFFLINE=1
RUN useradd --uid 10001 --no-create-home appuser
WORKDIR /app
COPY --from=builder /opt/venv /opt/venv
COPY --from=builder /model /model
COPY main.py .
USER 10001
EXPOSE 8000
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]