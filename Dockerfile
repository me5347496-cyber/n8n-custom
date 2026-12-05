
FROM n8nio/n8n:2.49.6

USER root

RUN apk add --no-cache \
    tesseract-ocr \
    tesseract-ocr-data-ara \
    tesseract-ocr-data-eng \
    poppler-utils

USER node
