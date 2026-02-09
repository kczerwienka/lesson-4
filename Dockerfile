# Zgodnie z zadaniem używamy Pythona 3.9 lub nowszego
FROM python:3.10-slim

# Ustawiamy zmienne środowiskowe, aby Python nie buforował wyjścia (ważne dla logów w Dockerze)
ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1

# Ustawiamy katalog roboczy w kontenerze
WORKDIR /app

# Kopiujemy plik z wymaganiami i instalujemy je
COPY requirements.txt /app/
RUN pip install --no-cache-dir -r requirements.txt

# Kopiujemy resztę kodu projektu (zostanie on wygenerowany później)
COPY . /app/

# Komenda startowa (zostanie nadpisana przez docker-compose, ale to dobra praktyka)
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]