
FROM python:3.12-slim

WORKDIR /client

# Installation des certificats système
RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Ajout du certificat racine mkcert
COPY rootCA.crt /usr/local/share/ca-certificates/mkcert-rootCA.crt
RUN update-ca-certificates

# Utilisation du magasin de certificats système par Python Requests
ENV REQUESTS_CA_BUNDLE=/etc/ssl/certs/ca-certificates.crt

# Installation des dépendances Python
COPY client/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copie du code applicatif
COPY client/ .

EXPOSE 5001

CMD ["gunicorn", "--bind", "0.0.0.0:5001", "app:createApp()"]
