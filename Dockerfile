
# Stage 1: Install OCR tools
FROM debian:trixie-slim AS ocr

RUN apt-get update && apt-get install -y --no-install-recommends \
    tesseract-ocr \
    tesseract-ocr-ara \
    tesseract-ocr-eng \
    poppler-utils \
    && rm -rf /var/lib/apt/lists/*

# Stage 2: Custom n8n
FROM n8nio/n8n:2.49.6-debian

COPY --from=ocr /usr/ /usr/

USER node
