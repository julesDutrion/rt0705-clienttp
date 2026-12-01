
FROM python:3.12-slim

WORKDIR /client

# Installation des dépendances
COPY client/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copie du code applicatif
COPY client/ .

EXPOSE 5001

CMD ["gunicorn", "--bind", "0.0.0.0:5001", "app:createApp()"]
