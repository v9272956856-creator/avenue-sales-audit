FROM python:3.12-slim
WORKDIR /code
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
COPY pyproject.toml ./
COPY app ./app
COPY db ./db
COPY onlinepbx_collector ./onlinepbx_collector
COPY dashboard ./dashboard
COPY migrations ./migrations
RUN pip install --no-cache-dir .
