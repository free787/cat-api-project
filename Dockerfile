# Використовуємо легку версію Python 3.11
FROM python:3.11-slim

# Запобігаємо створенню .pyc файлів та буферизації виводу (корисно для логів)
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Робоча папка всередині контейнера
WORKDIR /app

# Спочатку копіюємо тільки файл вимог, щоб кешувати встановлення бібліотек
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Тепер копіюємо весь інший код
COPY . .

# Відкриваємо порт 8080 (стандартний для багатьох хмарних сервісів)
EXPOSE 8080

# Команда запуску. Використовуємо змінну PORT або 8080 за замовчуванням
CMD ["sh", "-c", "python -m uvicorn src.main:app --host 0.0.0.0 --port ${PORT:-8080}"]