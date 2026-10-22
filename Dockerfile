FROM python:3.11-slim

WORKDIR /app

RUN pip install --no-cache-dir requests

COPY Python/WetherP.py .

# В контейнере нет экрана; SimInTech работает на хост-машине.
# Ключ передаётся при запуске: docker run -e OPENWEATHER_API_KEY=...
ENV HEADLESS=1 \
    UDP_HOST=host.docker.internal \
    UDP_PORT=6501 \
    COORDS_PORT=6502 \
    PYTHONUNBUFFERED=1

EXPOSE 6502/udp

CMD ["python", "WetherP.py"]
