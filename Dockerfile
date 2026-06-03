FROM python:3.13-slim

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

RUN apt-get update && apt-get install -y libpq-dev gcc

RUN pip install uv

COPY requirements.txt /app/
RUN uv pip install --system --no-cache -r requirements.txt

COPY . /app/