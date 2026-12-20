FROM python:3.13-slim
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1 PIP_NO_CACHE_DIR=1
RUN apt-get update && apt-get install -y --no-install-recommends ffmpeg ca-certificates unzip \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /opt/shortloop-build
COPY SHORTLOOP_source_clean.zip /opt/shortloop-build/source.zip
RUN python -c "import zipfile; zipfile.ZipFile('source.zip').extractall('/opt/shortloop-build/extracted')"
WORKDIR /srv/shortloop
RUN cp -a /opt/shortloop-build/extracted/shortloop/. /srv/shortloop/ \
    && pip install --no-cache-dir -r requirements.txt \
    && useradd --create-home --uid 10001 shortloop \
    && mkdir -p /srv/shortloop/storage/videos /srv/shortloop/storage/thumbnails \
    && chown -R shortloop:shortloop /srv/shortloop
USER shortloop
EXPOSE 8000
CMD ["sh", "-c", "alembic upgrade head && exec uvicorn app.main:app --host 0.0.0.0 --port ${PORT:-8000} --proxy-headers"]
