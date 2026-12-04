FROM python:3.14-slim
WORKDIR /app
<<<<<<< HEAD

RUN pip install --no-cache-dir requests

COPY Python/WetherP.py .

# В контейнере нет экрана; SimInTech работает на хост-машине.
# Ключ передаётся при запуске: docker run -e OPENWEATHER_API_KEY=...
ENV HEADLESS=1 \
    UDP_HOST=host.docker.internal \
    UDP_PORT=6501 \
    COORDS_PORT=6502 \
    PYTHONUNBUFFERED=1

=======
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY ./Python .
>>>>>>> 66cec77613ec8501a8f9d2be300fd7da1e82d0a0
EXPOSE 6502/udp

CMD ["python", "WetherP.py"]
