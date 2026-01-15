#!/bin/bash

# Создаем папки
mkdir -p ssl-temp
mkdir -p src/main/resources/ssl

echo "🔐 Создаем корневой CA..."
openssl req -x509 -newkey rsa:2048 -days 3650 -nodes \
  -keyout ssl-temp/ca.key -out ssl-temp/ca.crt \
  -subj "/C=RU/CN=MyRootCA" \
  -addext "basicConstraints=critical,CA:TRUE"

echo "🖥️  Создаем серверный сертификат..."
openssl req -newkey rsa:2048 -nodes \
  -keyout ssl-temp/server.key -out ssl-temp/server.csr \
  -subj "/CN=localhost"

openssl x509 -req -in ssl-temp/server.csr \
  -CA ssl-temp/ca.crt -CAkey ssl-temp/ca.key -CAcreateserial \
  -out ssl-temp/server.crt -days 365 \
  -extfile <(echo "subjectAltName=DNS:localhost,IP:127.0.0.1")

echo "📦 Создаем PKCS12 хранилище для сервера..."
openssl pkcs12 -export \
  -in ssl-temp/server.crt -inkey ssl-temp/server.key \
  -out src/main/resources/ssl/server.p12 \
  -name server -password pass:changeit

echo "✅ Серверные сертификаты готовы!"
echo "📁 Файлы:"
echo "  - src/main/resources/ssl/server.p12"
echo "  - ssl-temp/ca.crt (сохраните для клиента!)"

# Показываем CA сертификат
echo ""
echo "📋 CA сертификат (нужен для клиента):"
cat ssl-temp/ca.crt
