FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

# system deps (czasem potrzebne pod psycopg, cryptography itd.)
RUN apt-get update && apt-get install -y curl build-essential && rm -rf /var/lib/apt/lists/*

# install poetry
RUN pip install poetry

# kopiujemy tylko dependency files (cache Docker)
COPY pyproject.toml poetry.lock* ./

# nie tworzymy venv w kontenerze
RUN poetry config virtualenvs.create false \
 && poetry install --no-interaction --no-ansi --no-root

# kopiujemy kod
COPY . .

EXPOSE 8000

CMD ["uvicorn", "projectb.main:app", "--host", "0.0.0.0", "--port", "8000"]