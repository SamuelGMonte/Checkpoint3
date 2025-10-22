# fase 1
FROM python:3.11-alpine AS build-phase
WORKDIR /app

COPY requirements.txt .

RUN python -m venv /venv \ && /venv/bin/pip install --no-cache-dir -r requirements.txt

# fase 2
FROM python:3.11-alpine

WORKDIR /app

COPY --from=build-phase /venv /venv

ENV PATH="/venv/bin"

COPY app.py .

EXPOSE 5000

CMD ["python", "app.py"]
