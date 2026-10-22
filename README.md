# Temperature
Модель температуры

## Запуск погодного сервиса

Ключ OpenWeatherMap берётся из переменной окружения `OPENWEATHER_API_KEY`.
Без ключа сервис отправляет смоделированную погоду.

```powershell
$env:OPENWEATHER_API_KEY = "<ваш ключ>"
python Python/WetherP.py
```

Другие переменные: `UDP_HOST` (по умолчанию `127.0.0.1`), `UDP_PORT` (`6501`),
`COORDS_PORT` (`6502`), `HEADLESS=1` — без окна.

## Docker

```powershell
docker build -t temperature-weather .
docker run --rm -e OPENWEATHER_API_KEY=<ваш ключ> -p 6502:6502/udp temperature-weather
```

В контейнере сервис работает без окна и отправляет погоду на хост
(`host.docker.internal:6501`), где запущен SimInTech.
